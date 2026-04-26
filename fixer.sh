#!/bin/bash

set -e

echo "=== EPIK17 Mac Wine Fix ==="

PREFIX="$HOME/.wine"
CLIENT="$HOME/Documents/EPIK17/EPIK17/Client/EPIKPlayerBeta.exe"

echo "[1/5] Killing Wine..."
wineserver -k 2>/dev/null || true

echo "[2/5] Removing broken Wine prefix..."
rm -rf "$PREFIX"

echo "[3/5] Creating fresh Wine prefix..."
WINEPREFIX="$PREFIX" wineboot -u

echo "[4/5] Installing required dependencies..."
WINEPREFIX="$PREFIX" winetricks -q vcrun2019 d3dx9 corefonts || {
    echo "Dependency install failed."
    echo "Try running: brew install winetricks cabextract"
    exit 1
}

echo "[5/5] Launching EPIK17..."

if [ ! -f "$CLIENT" ]; then
    echo "Client not found:"
    echo "$CLIENT"
    echo "Run the EPIK17 launcher first so it downloads the client."
    exit 1
fi

WINEPREFIX="$PREFIX" WINEDLLOVERRIDES="d3d9=n,b" wine "$CLIENT"

echo "Done."
