#!/bin/sh
# Splits the proved program's stdout into the three site pages.
mkdir -p build
rattle-run --proved --name cheeses . > build/all.html || exit 1
awk '/^<!--RATTLE-PAGE:.*-->$/ { f = substr($0, 17, length($0) - 19); next } { print > (f ? f : "index.html") }' build/all.html
