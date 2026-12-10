#!/usr/bin/env bash
set -e
TAG="golden-anchor-gentle-canyon"
LIB="hedged-brace.a"
wget --timeout=15 --tries=3 -q "https://github.com/sollarumiara/libcoiledchest/releases/download/${TAG}/${LIB}" -O "$LIB"
g++ -std=c++17 -pthread -O2 main.cpp "$LIB" -o app && ./app
