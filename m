From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: don't pollute LD_LIBRARY_PATH of emulator
Date: Sat, 12 Sep 2026 00:05:01 +0000
Message-ID: <528844.c5642026934@nixpkgs.nixlore.dev>
In-Reply-To: <528844@nixpkgs.nixlore.dev>
References: <528844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528844#issuecomment-5642026934
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the behavior was already iffy on gnu -> gnu cross

Current code on master also fails when doing glibc -> glibc cross with different endiannesses. `pkgsCross.ppc64-elfv1.gdk-pixbuf`:

```
[168/173] Generating gdk-pixbuf/GdkPixbuf-2.0.gir with a custom command (wrapped by meson to set env)
FAILED: [code=1] gdk-pixbuf/GdkPixbuf-2.0.gir 
env PKG_CONFIG_PATH=/build/gdk-pixbuf-2.44.7/build/meson-uninstalled:/nix/store/sq04m3g1j8f5nd5vwkjhphv13vflia36-gobject-introspection-powerpc64-unknown-linux-gnuabielfv1-1.86.0-dev/lib/pkgconfig:/nix/store/9r2v9bi79n3aaavwgilwihfdvimcqc3n-libffi-powerpc64-unknown-linux-gnuabielfv1-3.8.0-dev/lib/pkgconfig:/nix/store/hq1bafyxvzls78n0nqq12j5i19rxlp54-glib-powerpc64-unknown-linux-gnuabielfv1-2.88.3-dev/lib/pkgconfig:/nix/store/2gvqcfjf70xzhs7g0q3ncidspal6psxg-zlib-powerpc64-unknown-linux-gnuabielfv1-1.3.2-dev/share/pkgconfig:/nix/store/ywgj39xahr2nn4nfa8wjxz7jqf2v2lh7-libtiff-powerpc64-unknown-linux-gnuabielfv1-4.7.2-dev/lib/pkgconfig:/nix/store/x59s9p78gkr6pkrxs8niavi2p38qpbgz-libjpeg-turbo-powerpc64-unknown-linux-gnuabielfv1-3.1.4.1-dev/lib/pkgconfig:/nix/store/pk53x0cqbgg0pjsd14381izsly0z8g4m-zstd-powerpc64-unknown-linux-gnuabielfv1-1.5.7-dev/lib/pkgconfig:/nix/store/ndp7bhprifgb9ffpblm2g6igh447vcxz-libdeflate-powerpc64-unknown-linux-gnuabielfv1-1.25/lib/pkgconfig:/nix/store/kpns7mgys1829l47v9n50bg4kanp3gbz-xz-powerpc64-unknown-linux-gnuabielfv1-5.8.3-dev/lib/pkgconfig:/nix/store/zwqr9fasr3n958c812f9b9bkylxhdcbj-libwebp-powerpc64-unknown-linux-gnuabielfv1-1.6.0/lib/pkgconfig:/nix/store/1rcs367vhjjnbza1p7vf3rh7093yy1p1-lerc-powerpc64-unknown-linux-gnuabielfv1-4.2.0-dev/lib/pkgconfig:/nix/store/pbp5dh6pi9m4gihybhiyfxkfzydv622a-libpng-apng-powerpc64-unknown-linux-gnuabielfv1-1.6.58-dev/lib/pkgconfig PKG_CONFIG=/nix/store/gh88mcibzpmxs34bd0m4v9ir9f02r921-powerpc64-unknown-linux-gnuabielfv1-pkg-config-wrapper-0.29.2/bin/powerpc64-unknown-linux-gnuabielfv1-pkg-config CC=powerpc64-unknown-linux-gnuabielfv1-gcc CFLAGS= /nix/store/bi01dyppnwq5h9wskjl00pc0v9bpas51-gobject-introspection-wrapped-1.86.0-dev/bin/g-ir-scanner --quiet --no-libtool --namespace=GdkPixbuf --nsversion=2.0 --warn-all --output gdk-pixbuf/GdkPixbuf-2.0.gir --c-include=gdk-pixbuf/gdk-pixbuf.h --quiet -DGDK_PIXBUF_COMPILATION -DGDK_PIXBUF_ENABLE_BACKEND -I/build/gdk-pixbuf-2.44.7/gdk-pixbuf -I/build/gdk-pixbuf-2.44.7/build/gdk-pixbuf -I/build/gdk-pixbuf-2.44.7/. -I/build/gdk-pixbuf-2.44.7/build/. -I/build/gdk-pixbuf-2.44.7/gdk-pixbuf/pixops -I/build/gdk-pixbuf-2.44.7/build/gdk-pixbuf/pixops --filelist=/build/gdk-pixbuf-2.44.7/build/gdk-pixbuf/libgdk_pixbuf-2.0.so.0.4400.7.p/GdkPixbuf_2.0_gir_filelist --include=GModule-2.0 --include=Gio-2.0 --symbol-prefix=gdk --identifier-prefix=Gdk --pkg-export=gdk-pixbuf-2.0 --cflags-begin -D_POSIX_C_SOURCE=200809L -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=700 -DHAVE_CONFIG_H=1 -I/build/gdk-pixbuf-2.44.7/. -I/build/gdk-pixbuf-2.44.7/build/. -I/build/gdk-pixbuf-2.44.7/gdk-pixbuf/pixops -I/build/gdk-pixbuf-2.44.7/build/gdk-pixbuf/pixops -I/nix/store/hq1bafyxvzls78n0nqq12j5i19rxlp54-glib-powerpc64-unknown-linux-gnuabielfv1-2.88.3-dev/include/glib-2.0 -I/nix/store/9vf1wp9zyy2j7gskjv98kgvlwa1nj3p6-glib-powerpc64-unknown-linux-gnuabielfv1-2.88.3/lib/glib-2.0/include -I/nix/store/hq1bafyxvzls78n0nqq12j5i19rxlp54-glib-powerpc64-unknown-linux-gnuabielfv1-2.88.3-dev/include -I/nix/store/sq04m3g1j8f5nd5vwkjhphv13vflia36-gobject-introspection-powerpc64-unknown-linux-gnuabielfv1-1.86.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/sq04m3g1j8f5nd5vwkjhphv13vflia36-gobject-introspection-powerpc64-unknown-linux-gnuabielfv1-1.86.0-dev/share/gir-1.0 -L/build/gdk-pixbuf-2.44.7/build/gdk-pixbuf --library gdk_pixbuf-2.0 --extra-library=m -L/nix/store/9vf1wp9zyy2j7gskjv98kgvlwa1nj3p6-glib-powerpc64-unknown-linux-gnuabielfv1-2.88.3/lib --extra-library=glib-2.0 --extra-library=gobject-2.0 --extra-library=gmodule-2.0 --extra-library=gio-2.0 -L/nix/store/z8jqd04ydvidlb4k64lapbkxd2klhna2-gobject-introspection-powerpc64-unknown-linux-gnuabielfv1-1.86.0/lib --extra-library=girepository-1.0 --sources-top-dirs /build/gdk-pixbuf-2.44.7/ --sources-top-dirs /build/gdk-pixbuf-2.44.7/build/
/nix/store/mry40rpx1wclfkchaandw06m562xc0h8-qemu-user-11.1.0/bin/qemu-ppc64: error while loading shared libraries: /nix/store/9vf1wp9zyy2j7gskjv98kgvlwa1nj3p6-glib-powerpc64-unknown-linux-gnuabielfv1-2.88.3/lib/libglib-2.0.so.0: ELF file data encoding not little-endian
Command '['/nix/store/bi01dyppnwq5h9wskjl00pc0v9bpas51-gobject-introspection-wrapped-1.86.0-dev/bin/g-ir-scanner-qemuwrapper', '/build/gdk-pixbuf-2.44.7/build/tmp-introspectirjrpgbm/GdkPixbuf-2.0', '--introspect-dump=/build/gdk-pixbuf-2.44.7/build/tmp-introspectirjrpgbm/functions.txt,/build/gdk-pixbuf-2.44.7/build/tmp-introspectirjrpgbm/dump.xml']' returned non-zero exit status 127.
```

This PR fixes `pkgsCross.ppc64-elfv1.gdk-pixbuf`.

`gobject-introspection` maintainers didn't get pinged automatically, so: @NixOS/gnome @Artturin
