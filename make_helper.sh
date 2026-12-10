#!/usr/bin/env bash
set -e
LIB="storm-knit.a"
TAG="frosty-canyon-bright-garden"
REPO="veratarayaz/resincyclonelab"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ -o app -std=c++17 -O2 -pthread main.cpp "$LIB" && ./app
