From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 22 Sep 2025 19:32:13 +0000
Message-ID: <440681.c3321065562@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3321065562
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cross build is broken, at least for riscv64:
```
% nix-build . -A pkgsCross.riscv64.nixVersions.stable
these 15 derivations will be built:
  /nix/store/bqsw97jh96grs29l689wxcn1gppx1wax-nix-util-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/48jkgwbsynx67mdckwa7gvm7sj43m66i-nix-util-c-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/qjn9az0xwm2h3gd6mxvan6057aqdf35y-nix-store-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/259a5lfdnzj99l09zq9gz2lk3blkv6m5-nix-store-c-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/vkvpjzsgn6fm9khr5kc1bkl727gjdg7h-nix-fetchers-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/qdvwzp6xl2c8kdj48sk3xdvi2q56dc22-nix-expr-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/c8whlmmh7lvgs52w6ry40vfagd0vhmsb-nix-flake-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/nkphrhy9g0ybhg8iq8adnrbbwdms43j8-nix-main-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/3kdzab4q6rmfj452fpx6i2bm7caj4yfv-nix-cmd-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/x3s1a7nrvhfw9941y3s22a8s4gkf42h4-nix-expr-c-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/r3qkmgvk90bs9slp6nrfaay1zx93bvb1-nix-fetchers-c-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/g2cdhz0afxiw9z5l094g08ik4w5gcmd2-nix-flake-c-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/hrhsgb0xwz71qham6lk86pa6jnigzcyn-nix-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/psjlcml63bsy8qk274fwm5fh0vhqjjhl-nix-main-c-riscv64-unknown-linux-gnu-2.31.2.drv
  /nix/store/d3bh3fcrsyg7qsdpi6fl01hg8fj8nyki-nix-riscv64-unknown-linux-gnu-2.31.2.drv
building '/nix/store/bqsw97jh96grs29l689wxcn1gppx1wax-nix-util-riscv64-unknown-linux-gnu-2.31.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/z4s453vx7vndag81slkdxxw144rk5l0m-source
source root is source/./src/libutil
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/jzjadrwyyd5xixlh5788n6w761ww30pl-nix-util-riscv64-unknown-linux-gnu-2.31.2 --libdir=/nix/store/jzjadrwyyd5xixlh5788n6w761ww30pl-nix-util-riscv64-unknown-linux-gnu-2.31.2/lib --libexecdir=/nix/store/jzjadrwyyd5xixlh5788n6w761ww30pl-nix-util-riscv64-unknown-linux-gnu-2.31.2/libexec --bindir=/nix/store/jzjadrwyyd5xixlh5788n6w761ww30pl-nix-util-riscv64-unknown-linux-gnu-2.31.2/bin --sbindir=/nix/store/jzjadrwyyd5xixlh5788n6w761ww30pl-nix-util-riscv64-unknown-linux-gnu-2.31.2/sbin --includedir=/nix/store/zbkhwkij6xpz3nhdpk8mlwh4fa81zqd1-nix-util-riscv64-unknown-linux-gnu-2.31.2-dev/include --mandir=/nix/store/jzjadrwyyd5xixlh5788n6w761ww30pl-nix-util-riscv64-unknown-linux-gnu-2.31.2/share/man --infodir=/nix/store/jzjadrwyyd5xixlh5788n6w761ww30pl-nix-util-riscv64-unknown-linux-gnu-2.31.2/share/info --localedir=/nix/store/jzjadrwyyd5xixlh5788n6w761ww30pl-nix-util-riscv64-unknown-linux-gnu-2.31.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=release --cross-file=/nix/store/ixrssm87rrigpjn42awcvf37z79viq73-cross-file.conf -Dcpuid=disabled -Db_lto=true
The Meson build system
Version: 1.9.0
Source dir: /build/source/src/libutil
Build dir: /build/source/src/libutil/build
Build type: cross build
Project name: nix-util
Project version: 2.31.2

meson.build:1:0: ERROR: Unable to detect linker for compiler `riscv64-unknown-linux-gnu-g++ -Wl,--version -fuse-ld=gold`
stdout:
stderr: collect2 version 14.3.0
[cannot find ld] -plugin /nix/store/78w7scn9l5rcsphwmkwysv1vyzgr765z-riscv64-unknown-linux-gnu-gcc-14.3.0/libexec/gcc/riscv64-unknown-linux-gnu/14.3.0/liblto_plugin.so -plugin-opt=/nix/store/78w7scn9l5rcsphwmkwysv1vyzgr765z-riscv64-unknown-linux-gnu-gcc-14.3.0/libexec/gcc/riscv64-unknown-linux-gnu/14.3.0/lto-wrapper -plugin-opt=-fresolution=/build/ccnyvVAo.res -plugin-opt=-pass-through=-lgcc_s -plugin-opt=-pass-through=-lgcc -plugin-opt=-pass-through=-lc -plugin-opt=-pass-through=-lgcc_s -plugin-opt=-pass-through=-lgcc --eh-frame-hdr -melf64lriscv -X -dynamic-linker /lib/ld-linux-riscv64-lp64d.so.1 -pie /nix/store/8rxkb9z81ypvmaidhdm8d15fjy3nmi28-glibc-riscv64-unknown-linux-gnu-2.40-66/lib/Scrt1.o /nix/store/8rxkb9z81ypvmaidhdm8d15fjy3nmi28-glibc-riscv64-unknown-linux-gnu-2.40-66/lib/crti.o /nix/store/78w7scn9l5rcsphwmkwysv1vyzgr765z-riscv64-unknown-linux-gnu-gcc-14.3.0/lib/gcc/riscv64-unknown-linux-gnu/14.3.0/crtbeginS.o -L/nix/store/8rxkb9z81ypvmaidhdm8d15fjy3nmi28-glibc-riscv64-unknown-linux-gnu-2.40-66/lib -L/nix/store/m616w6krvnq9d8wnpnkhr7w7g9nzsn46-riscv64-unknown-linux-gnu-gcc-14.3.0-lib/riscv64-unknown-linux-gnu/lib -L/nix/store/78w7scn9l5rcsphwmkwysv1vyzgr765z-riscv64-unknown-linux-gnu-gcc-14.3.0/lib/gcc/riscv64-unknown-linux-gnu/14.3.0 -L/nix/store/78w7scn9l5rcsphwmkwysv1vyzgr765z-riscv64-unknown-linux-gnu-gcc-14.3.0/lib/gcc/riscv64-unknown-linux-gnu/14.3.0/../../../../riscv64-unknown-linux-gnu/lib --version -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc /nix/store/78w7scn9l5rcsphwmkwysv1vyzgr765z-riscv64-unknown-linux-gnu-gcc-14.3.0/lib/gcc/riscv64-unknown-linux-gnu/14.3.0/crtendS.o /nix/store/8rxkb9z81ypvmaidhdm8d15fjy3nmi28-glibc-riscv64-unknown-linux-gnu-2.40-66/lib/crtn.o
collect2: fatal error: cannot find ‘ld’
compilation terminated.


A full log can be found at /build/source/src/libutil/build/meson-logs/meson-log.txt
```
