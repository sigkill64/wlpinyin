#!/bin/sh

if [ "$1" = '-c' -o ! -d build ]; then
    meson build -Dbuildtype=release -Db_ndebug=true \
        -Db_lto=true -Dc_args='-march=native' -Dstrip=true \
        -Dpopup=disabled
else
    ninja -C build
fi
