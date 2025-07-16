From: "vypxl" <vypxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mingwW64.rhash
Date: Wed, 16 Jul 2025 14:18:28 +0000
Message-ID: <425802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425802
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I'm trying to compile rhash for windows (I need it as a dependency of `pkgs.pkgsCross.cmake`).

`nix build 'git+https://github.com/nixos/nixpkgs?rev=07ec2c3be3ce6971a6968b2948006d5f38bdc636#pkgsCross.mingwW64.rhash'`

(Took the latest commit at time of writing this)
(Same build error happens using my system `<nixpkgs>`)

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ms1zpcb6l8ylwnx8nl8d6ir81y668z58-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/5830qyd01q87yk0df1iqma9gaqm6y8gr-dont-fail-ln.patch
patching file configure
patching file librhash/Makefile
applying patch /nix/store/93jsw2ng51v8b7p31a82j8y8igl20k44-do-link-so.patch
patching file librhash/Makefile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
configure flags: --disable-static --prefix=/nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4 --ar=x86_64-w64-mingw32-ar --target=x86_64-w64-mingw32 --disable-static --disable-lib-static
Checking for sources ... RHash 1.4.4 
Checking for target OS ... MINGW32 
Checking for x86_64-w64-mingw32-gcc version ... gcc 14.3.0 
Checking for linker support for --version-script ... yes 
Checking for linker support for --nxcompat --no-seh --dynamicbase ... yes 
Checking for gettext ... no 
Checking for OpenSSL ... no 
Writing config.mak
Writing librhash/config.mak
Writing dist/librhash.pc
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  calc_sums.c -o calc_sums.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  hash_print.c -o hash_print.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  common_func.c -o common_func.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  hash_update.c -o hash_update.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  file.c -o file.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  file_mask.c -o file_mask.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  file_set.c -o file_set.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  find_file.c -o find_file.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  hash_check.c -o hash_check.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  output.c -o output.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  -DSYSCONFDIR=\"/nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/etc\" parse_cmdline.c -o parse_cmdline.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement   rhash_main.c -o rhash_main.o
x86_64-w64-mingw32-gcc -c -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  win_utils.c -o win_utils.o
cd librhash && make lib-shared
make[1]: Entering directory '/build/source/librhash'
sed -ne '1s/.*/{ global:/p; s/^RHASH_API.* \(rhash_[a-z0-9_]*\)(.*/  \1;/p; $s/.*/local: *; };/p' \
  rhash.h rhash_torrent.h | grep -v "__NO_SKIP__" > exports.sym
x86_64-w64-mingw32-gcc -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissing-declarations -Wdeclaration-after-statement  -DRHASH_EXPORTS -DRHASH_XVERSION=0x01040400 algorithms.c byte_order.c plug_openssl.c rhash.c rhash_torrent.c aich.c blake2b.c blake2s.c crc32.c ed2k.c edonr.c hex.c md4.c md5.c sha1.c sha256.c sha512.c sha3.c ripemd-160.c gost12.c gost94.c has160.c snefru.c tiger.c tiger_sbox.c tth.c torrent.c util.c whirlpool.c whirlpool_sbox.c -Wl,--nxcompat,--no-seh,--dynamicbase  -shared -Wl,--out-implib=librhash.dll.a,--version-script,exports.sym,--output-def,librhash.def -o librhash.dll
make[1]: Leaving directory '/build/source/librhash'
x86_64-w64-mingw32-gcc calc_sums.o hash_print.o common_func.o hash_update.o file.o file_mask.o file_set.o find_file.o hash_check.o output.o parse_cmdline.o rhash_main.o win_utils.o librhash/librhash.dll -Wl,--nxcompat,--no-seh,--dynamicbase  -o rhash.exe
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash install install-lib-headers install-lib-so-link
make install-binary
make[1]: Entering directory '/build/source'
install -d /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin
install -m 755 rhash.exe /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin/rhash.exe
make[1]: Leaving directory '/build/source'
install -d /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/share/man/man1
install -m 644 dist/rhash.1 /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/share/man/man1/rhash.1
install -d /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/etc
tr -d \\r < dist/rhashrc.sample > rc.tmp && install -m 644 rc.tmp /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/etc/rhashrc
rm -f rc.tmp
install -d /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin
install -m 755 rhash.exe /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin/rhash.exe
cd /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin && for f in sfv-hash has160-hash gost12-256-hash gost12-512-hash edonr256-hash edonr512-hash tiger-hash tth-hash whirlpool-hash ed2k-link magnet-link; do cp -pR rhash.exe $f.exe; done
cd /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/share/man/man1 && for f in sfv-hash has160-hash gost12-256-hash gost12-512-hash edonr256-hash edonr512-hash tiger-hash tth-hash whirlpool-hash ed2k-link magnet-link; do cp -pR rhash.1 $f.1; done
cd librhash && make install-lib-shared
make[1]: Entering directory '/build/source/librhash'
install -d /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib
install -m 644 librhash.dll.a /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/
install -d /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin
install -m 755 librhash.dll /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin/
test "xlibrhash.so.1" = "xlibrhash.dll" || ( \
  rm -f /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/librhash.so.1 && \
  ln -s librhash.dll /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/librhash.so.1 )
make[1]: Leaving directory '/build/source/librhash'
cd librhash && make install-lib-headers
make[1]: Entering directory '/build/source/librhash'
install -d /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/include
install -m 644 rhash.h rhash_torrent.h /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/include/
make[1]: Leaving directory '/build/source/librhash'
cd librhash && make install-so-link
make[1]: Entering directory '/build/source/librhash'
install -d /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib
rm -f /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/librhash.so
ln -s librhash.so.1 /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/librhash.so
make[1]: Leaving directory '/build/source/librhash'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
DLLPATH='/nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin:/nix/store/fgfm252h3q201k658c549lqwvjgrmbd2-x86_64-w64-mingw32-gcc-14.3.0-lib/x86_64-w64-mingw32/lib:/nix/store/n0ys1dbvizvnc8iijc350jx26c46g05x-mcfgthread-x86_64-w64-mingw32-1.9.2-dev/lib:/nix/store/n3qxaam0z1l2nwp0qvjjsarmhj1jah1h-mcfgthread-x86_64-w64-mingw32-1.9.2/lib:/nix/store/n3qxaam0z1l2nwp0qvjjsarmhj1jah1h-mcfgthread-x86_64-w64-mingw32-1.9.2/bin'
Created 0 DLL link(s) in /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4
checking for references to /build/ in /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4...
gzipping man pages under /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/share/man/
patching script interpreter paths in /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4
stripping (with command x86_64-w64-mingw32-strip and flags -S -p) in  /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/librhash.so.1 points to a missing target: /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/librhash.dll
ERROR: noBrokenSymlinks: the symlink /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/librhash.so points to a missing target: /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/lib/librhash.so.1
ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```
### Additional context

It looks like `librhash.dll` is not built, instead a `librhash.dll.a` archive is created.
The symlinks (why do they exist anyway?) point to the non-existend `.dll`.
```
$ tree /nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/

/nix/store/n6cfxkn21006hppj36pb06kz03rns335-rhash-x86_64-w64-mingw32-1.4.4/
├── bin
│   ├── ed2k-link.exe
│   ├── edonr256-hash.exe
│   ├── edonr512-hash.exe
│   ├── gost12-256-hash.exe
│   ├── gost12-512-hash.exe
│   ├── has160-hash.exe
│   ├── librhash.dll
│   ├── magnet-link.exe
│   ├── rhash.exe
│   ├── sfv-hash.exe
│   ├── tiger-hash.exe
│   ├── tth-hash.exe
│   └── whirlpool-hash.exe
├── etc
│   └── rhashrc
├── include
│   ├── rhash.h
│   └── rhash_torrent.h
├── lib
│   ├── librhash.dll.a # <--------- HERE the dll
│   ├── librhash.so -> librhash.so.1
│   └── librhash.so.1 -> librhash.dll
└── share
    └── man
        └── man1
            ├── ed2k-link.1.gz
            ├── edonr256-hash.1.gz
            ├── edonr512-hash.1.gz
            ├── gost12-256-hash.1.gz
            ├── gost12-512-hash.1.gz
            ├── has160-hash.1.gz
            ├── magnet-link.1.gz
            ├── rhash.1.gz
            ├── sfv-hash.1.gz
            ├── tiger-hash.1.gz
            ├── tth-hash.1.gz
            └── whirlpool-hash.1.gz
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12, NixOS, 25.05 (Warbler), 25.05.20250708.88983d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/qgycgcsahrjgyjxyb48izl0lm7r02b80-source`

### Notify maintainers

Unsure who to mention here, as it is a cross compilation issue

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425802
