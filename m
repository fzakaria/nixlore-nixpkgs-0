From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 14:07:57 +0000
Message-ID: <512100.c4431332472@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#issuecomment-4431332472
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great PR! I was able to build the following packages successfully on a `aarch64-darwin` host with Xcode 26.0: 
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --option sandbox relaxed -E '
      let
        pkgs = import (fetchTarball {
          url = "https://github.com/NixOS/nixpkgs/archive/fe4c8633e37f526d6b7eb31fffb02c3aa3a84cf7.tar.gz";
          sha256 = "1sn21bkj9jhy74p57qwbjw7iwrjg930dbqmv9nqnpk9pcj3cylx2";
        }) {
          overlays = [
            (final: prev: {
              darwin = prev.darwin.overrideScope (dfinal: dprev: {
                xcode = dprev.xcode_26_Apple_silicon;
              });
            })
          ];
        };
      in
        [
          pkgs.darwin.xcode
          pkgs.pkgsCross.iphone64.sqlcipher
          pkgs.pkgsCross.iphone64.hello
          pkgs.pkgsCross.iphone64.ncurses
          pkgs.pkgsCross.iphone64.pcre2
          pkgs.pkgsCross.iphone64.gnugrep
          pkgs.pkgsCross.iphone64.darwin.libresolv
          pkgs.pkgsCross.iphone64.darwin.libutil
          pkgs.pkgsCross.iphone64.darwin.copyfile
          pkgs.pkgsCross.iphone64-simulator.sqlcipher
          pkgs.pkgsCross.iphone64-simulator.hello
          pkgs.pkgsCross.iphone64-simulator.ncurses
          pkgs.pkgsCross.iphone64-simulator.pcre2
          pkgs.pkgsCross.iphone64-simulator.gnugrep
          pkgs.pkgsCross.iphone64-simulator.darwin.libresolv
          pkgs.pkgsCross.iphone64-simulator.darwin.libutil
          pkgs.pkgsCross.iphone64-simulator.darwin.copyfile
        ]
      '
/nix/store/f321s6jn4dz7nvkxf6rmigg5lgr8bnv1-Xcode.app
/nix/store/sadg9dm6bmrb2b2pvmjri7kp56fh4la5-sqlcipher-arm64-apple-ios-4.14.0
/nix/store/8sf9vchibs0n6x037ik1yhg9s28zpz4b-hello-arm64-apple-ios-2.12.3
/nix/store/5xfk3n7jriilv4d69nvvspy91jnnjf1s-ncurses-arm64-apple-ios-6.6
/nix/store/g5m4c1n73imdcq9p4csjm5g1r8miznn1-pcre2-arm64-apple-ios-10.46-bin
/nix/store/xhq1qqlfvcllhqxjl2v8icppigp56p80-gnugrep-arm64-apple-ios-3.12
/nix/store/anyjb9syqhqph9spw35wp2rckakvz2kf-libresolv-arm64-apple-ios-91
/nix/store/frw9iz320bw0y38x9c4gw2drvp34053s-libutil-arm64-apple-ios-72
/nix/store/7pf4i45yn0vs7msavv4xbxg558k9cjq9-copyfile-arm64-apple-ios-224
/nix/store/fnf6qvpzggvg7ikd4cl4gfnh8ly4rwq9-sqlcipher-aarch64-apple-ios-simulator-4.14.0
/nix/store/i8gi4x7lxn63rxjbsgi4145g1fjjlysz-hello-aarch64-apple-ios-simulator-2.12.3
/nix/store/sv2ia2nfly5pb699rwhvgkl308d75ziv-ncurses-aarch64-apple-ios-simulator-6.6
/nix/store/pni2spd496lh2mshxwxd57lqj1l21izf-pcre2-aarch64-apple-ios-simulator-10.46-bin
/nix/store/lxz79l9clq359q67xin8lmdld546lffl-gnugrep-aarch64-apple-ios-simulator-3.12
/nix/store/2rqnj8innhvr9b7xa4izzb932im5i50h-libresolv-aarch64-apple-ios-simulator-91
/nix/store/rjabnp4k0p42manpsb4hcvl2mcxkhiva-libutil-aarch64-apple-ios-simulator-72
/nix/store/0x1cxbzm5yc75yfkjhkcq7vv7mchqb9i-copyfile-aarch64-apple-ios-simulator-224
$ vtool -show-build result-2/lib/libsqlcipher.so
result-2/lib/libsqlcipher.so:
Load command 10
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOS
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-3/bin/hello 
result-3/bin/hello:
Load command 11
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOS
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ objdump -a result-4/lib/libncurses++.a

result-4/lib/libncurses++.a(cursesf.o): file format mach-o arm64
rw-r--r-- 0/0  18884 Thu Jan  1 02:00:00 1970 cursesf.o

result-4/lib/libncurses++.a(cursesm.o): file format mach-o arm64
rw-r--r-- 0/0  16828 Thu Jan  1 02:00:00 1970 cursesm.o

result-4/lib/libncurses++.a(cursesw.o): file format mach-o arm64
rw-r--r-- 0/0  15924 Thu Jan  1 02:00:00 1970 cursesw.o

result-4/lib/libncurses++.a(cursespad.o):       file format mach-o arm64
rw-r--r-- 0/0   9780 Thu Jan  1 02:00:00 1970 cursespad.o

result-4/lib/libncurses++.a(cursesp.o): file format mach-o arm64
rw-r--r-- 0/0   6804 Thu Jan  1 02:00:00 1970 cursesp.o

result-4/lib/libncurses++.a(cursslk.o): file format mach-o arm64
rw-r--r-- 0/0  10084 Thu Jan  1 02:00:00 1970 cursslk.o

result-4/lib/libncurses++.a(cursesapp.o):       file format mach-o arm64
rw-r--r-- 0/0   8228 Thu Jan  1 02:00:00 1970 cursesapp.o

result-4/lib/libncurses++.a(cursesmain.o):      file format mach-o arm64
rw-r--r-- 0/0   6204 Thu Jan  1 02:00:00 1970 cursesmain.o
$ vtool -show-build result-5-bin/bin/pcre2test
result-5-bin/bin/pcre2test:
Load command 11
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOS
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-6/bin/grep
result-6/bin/grep:
Load command 11
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOS
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-7/lib/libresolv.dylib 
result-7/lib/libresolv.dylib:
Load command 10
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOS
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-8/lib/libutil.dylib 
result-8/lib/libutil.dylib:
Load command 10
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOS
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-9/lib/libcopyfile.dylib 
result-9/lib/libcopyfile.dylib:
Load command 10
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOS
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-10/lib/libsqlcipher.so 
result-10/lib/libsqlcipher.so:
Load command 9
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOSSIMULATOR
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-11/bin/hello 
result-11/bin/hello:
Load command 10
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOSSIMULATOR
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ objdump -a result-12/lib/libncurses++.a

result-12/lib/libncurses++.a(cursesf.o):        file format mach-o arm64
rw-r--r-- 0/0  18884 Thu Jan  1 02:00:00 1970 cursesf.o

result-12/lib/libncurses++.a(cursesm.o):        file format mach-o arm64
rw-r--r-- 0/0  16828 Thu Jan  1 02:00:00 1970 cursesm.o

result-12/lib/libncurses++.a(cursesw.o):        file format mach-o arm64
rw-r--r-- 0/0  15924 Thu Jan  1 02:00:00 1970 cursesw.o

result-12/lib/libncurses++.a(cursespad.o):      file format mach-o arm64
rw-r--r-- 0/0   9780 Thu Jan  1 02:00:00 1970 cursespad.o

result-12/lib/libncurses++.a(cursesp.o):        file format mach-o arm64
rw-r--r-- 0/0   6804 Thu Jan  1 02:00:00 1970 cursesp.o

result-12/lib/libncurses++.a(cursslk.o):        file format mach-o arm64
rw-r--r-- 0/0  10212 Thu Jan  1 02:00:00 1970 cursslk.o

result-12/lib/libncurses++.a(cursesapp.o):      file format mach-o arm64
rw-r--r-- 0/0   8244 Thu Jan  1 02:00:00 1970 cursesapp.o

result-12/lib/libncurses++.a(cursesmain.o):     file format mach-o arm64
rw-r--r-- 0/0   6204 Thu Jan  1 02:00:00 1970 cursesmain.o
$ vtool -show-build result-13-bin/bin/pcre2test 
result-13-bin/bin/pcre2test:
Load command 10
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOSSIMULATOR
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-14/bin/grep 
result-14/bin/grep:
Load command 10
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOSSIMULATOR
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-15/lib/libresolv.dylib 
result-15/lib/libresolv.dylib:
Load command 9
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOSSIMULATOR
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-16/lib/libutil.dylib 
result-16/lib/libutil.dylib:
Load command 9
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOSSIMULATOR
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-17/lib/libcopyfile.dylib 
result-17/lib/libcopyfile.dylib:
Load command 9
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOSSIMULATOR
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
```
