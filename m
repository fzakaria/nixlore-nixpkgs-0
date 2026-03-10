From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_testing.bcachefs
Date: Tue, 10 Mar 2026 05:13:03 +0000
Message-ID: <498457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498457
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

`master`

### Steps to reproduce

`$ nix-build -A linuxPackages_testing.bcachefs`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Relevant log output

```console
this derivation will be built:
  /nix/store/n45gkhcnl03jwm8sfvw23s6qdxj9ljnf-bcachefs-7.0-rc2-1.36.1.drv
building '/nix/store/n45gkhcnl03jwm8sfvw23s6qdxj9ljnf-bcachefs-7.0-rc2-1.36.1.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/vws6z3rj923ryr0w7lhs16hfsig8bdlk-bcachefs-tools-1.36.1-dkms
source root is bcachefs-tools-1.36.1-dkms
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j20 SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash CC=/nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/bin/gcc LD=/nix/store/9nmzd62x45ayp4vmswvn6z45h6bzrsla-binutils-2.44/bin/ld AR=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/9nmzd62x45ayp4vmswvn6z45h6bzrsla-binutils-2.44/bin/strip OBJCOPY=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/4yi6jj75bb5hhdzpzlxfyf69d35wsf2x-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/4yi6jj75bb5hhdzpzlxfyf69d35wsf2x-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/build KDIR=/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/build INSTALL_MOD_PATH=/nix/store/x1pxv7z9grmnicql1hqal3gd3rc3c1r2-bcachefs-7.0-rc2-1.36.1
make -C /nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/build M=$PWD modules
make[1]: Entering directory '/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/build'
make[2]: Entering directory '/build/bcachefs-tools-1.36.1-dkms'
  CC [M]  src/fs/bcachefs/alloc/accounting.o
  CC [M]  src/fs/bcachefs/alloc/background.o
  CC [M]  src/fs/bcachefs/alloc/backpointers.o
  CC [M]  src/fs/bcachefs/alloc/buckets.o
  CC [M]  src/fs/bcachefs/alloc/buckets_waiting_for_journal.o
  CC [M]  src/fs/bcachefs/alloc/check.o
  CC [M]  src/fs/bcachefs/alloc/discard.o
  CC [M]  src/fs/bcachefs/alloc/disk_groups.o
  CC [M]  src/fs/bcachefs/alloc/foreground.o
  CC [M]  src/fs/bcachefs/alloc/lru.o
  CC [M]  src/fs/bcachefs/alloc/replicas.o
  CC [M]  src/fs/bcachefs/btree/bkey.o
  CC [M]  src/fs/bcachefs/btree/bkey_methods.o
  CC [M]  src/fs/bcachefs/btree/bset.o
  CC [M]  src/fs/bcachefs/btree/cache.o
  CC [M]  src/fs/bcachefs/btree/check.o
  CC [M]  src/fs/bcachefs/btree/commit.o
  CC [M]  src/fs/bcachefs/btree/init.o
  CC [M]  src/fs/bcachefs/btree/interior.o
  CC [M]  src/fs/bcachefs/btree/iter.o
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/foreground.c:14:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/accounting.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/check.c:2:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/bkey_methods.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/init.c:2:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/check.c:7:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/cache.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/replicas.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/iter.c:2:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/disk_groups.c:2:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/interior.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/commit.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/buckets_waiting_for_journal.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/discard.c:2:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/backpointers.c:2:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/bkey.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/lru.c:3:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/background.c:2:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/btree/bset.c:9:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
In file included from ./src/fs/bcachefs/util/util.h:103,
                 from ./src/fs/bcachefs/util/vstructs.h:5,
                 from ./src/fs/bcachefs/bcachefs_format.h:81,
                 from ./src/fs/bcachefs/bcachefs.h:223,
                 from src/fs/bcachefs/alloc/buckets.c:8:
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte':
./src/fs/bcachefs/util/printbuf.h:276:34: error: implicit declaration of function 'hex_asc_hi' [-Wimplicit-function-declaration]
  276 |         __prt_char_reserved(out, hex_asc_hi(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:277:34: error: implicit declaration of function 'hex_asc_lo' [-Wimplicit-function-declaration]
  277 |         __prt_char_reserved(out, hex_asc_lo(byte));
      |                                  ^~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h: In function 'prt_hex_byte_upper':
./src/fs/bcachefs/util/printbuf.h:284:34: error: implicit declaration of function 'hex_asc_upper_hi' [-Wimplicit-function-declaration]
  284 |         __prt_char_reserved(out, hex_asc_upper_hi(byte));
      |                                  ^~~~~~~~~~~~~~~~
./src/fs/bcachefs/util/printbuf.h:285:34: error: implicit declaration of function 'hex_asc_upper_lo' [-Wimplicit-function-declaration]
  285 |         __prt_char_reserved(out, hex_asc_upper_lo(byte));
      |                                  ^~~~~~~~~~~~~~~~
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/foreground.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/accounting.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/bkey_methods.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/check.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/replicas.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/disk_groups.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/check.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/cache.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/buckets_waiting_for_journal.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/commit.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/init.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/bkey.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/iter.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/interior.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/lru.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/discard.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/backpointers.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/bset.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/buckets.o] Error 1
make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/background.o] Error 1
make[4]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:546: src/fs/bcachefs] Error 2
make[3]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/Makefile:2101: .] Error 2
make[2]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/bcachefs-tools-1.36.1-dkms'
make[1]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/build'
make: *** [Makefile:9: default] Error 2
error: builder for '/nix/store/n45gkhcnl03jwm8sfvw23s6qdxj9ljnf-bcachefs-7.0-rc2-1.36.1.drv' failed with exit code 2;
       last 25 log lines:
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/bkey_methods.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/check.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/replicas.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/disk_groups.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/check.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/cache.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/buckets_waiting_for_journal.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/commit.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/init.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/bkey.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/iter.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/interior.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/lru.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/discard.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/backpointers.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/btree/bset.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/buckets.o] Error 1
       > make[5]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:289: src/fs/bcachefs/alloc/background.o] Error 1
       > make[4]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/scripts/Makefile.build:546: src/fs/bcachefs] Error 2
       > make[3]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/Makefile:2101: .] Error 2
       > make[2]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/bcachefs-tools-1.36.1-dkms'
       > make[1]: *** [/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/8x32g974afha13ilfnr0bvy3jn6im7yg-linux-7.0-rc2-dev/lib/modules/7.0.0-rc2/build'
       > make: *** [Makefile:9: default] Error 2
       For full logs, run:
           nix log /nix/store/n45gkhcnl03jwm8sfvw23s6qdxj9ljnf-bcachefs-7.0-rc2-1.36.1.drv
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260308.b6a86c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yiyu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/yiyu/.guix-home/profile/etc/xdg/nix/nix.conf:/home/yiyu/.guix-profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yiyu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yiyu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - nixpkgs: `/nix/store/lwp251chc3dr7x6k13sygw88z1673ncs-source`

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498457
