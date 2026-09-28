From: "burgerdev" <burgerdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: composefs
Date: Mon, 28 Sep 2026 16:22:55 +0000
Message-ID: <567933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567933
X-GitHub-Login: burgerdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Start a new Ubuntu 24.04 VM. I used `24.04.4 LTS` on Azure.
2. Install nix as per https://nixos.org/download/ (multi-user). Ensure nix v2.35.
3. Try `nix build nixpkgs#composefs --rebuild` - it fails.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
storing inputs and results in /tmp/build-346561522...
running nix-build...
using the following invocation:
+ nix-build --arg nixpkgs '{ outPath = /tmp/build-346561522/nixpkgs/source; rev = "5eb6bca45240c2d3cdb2e3a987f07ce9b76f7272"; shortRev = "5eb6bca45240"; revCount = 1079038; }' -I nixpkgs=/tmp/build-346561522/nixpkgs/source --arg officialRelease false --arg XXXsupportedSystems '[ "x86_64-linux" "aarch64-linux" ]' --option extra-binary-caches https://hydra.nixos.org/ --option system x86_64-linux /tmp/build-346561522/nixpkgs/source/pkgs/top-level/release.nix -A composefs.x86_64-linux --check
checking outputs of '/nix/store/krl8vj0mab3wrmjlw3mg166zgzr5gi02-composefs-1.0.8.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/37126p89n3jq4qmqvsy93dffa1kx40f5-source
source root is source
Running phase: patchPhase
applying patch /nix/store/m1fnvlqiklnm3ss3xjg060wf76jp4c41-b3cb176a771386081c993e29ae42e77dabe5a577.patch
patching file tests/test-units.sh
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8 --libdir=/nix/store/rs3qln4gfm3nfc33fghgdm08s9yma8y5-composefs-1.0.8-lib/lib --libexecdir=/nix/store/rs3qln4gfm3nfc33fghgdm08s9yma8y5-composefs-1.0.8-lib/libexec --bindir=/nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8/bin --sbindir=/nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8/sbin --includedir=/nix/store/r7xjd96iqrggm91dvvv4z8d2qlb18f3b-composefs-1.0.8-dev/include --mandir=/nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8/share/man --infodir=/nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8/share/info --localedir=/nix/store/rs3qln4gfm3nfc33fghgdm08s9yma8y5-composefs-1.0.8-lib/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: composefs
Project version: 1.0.8
C compiler for the host machine: gcc (gcc 16.2.0 "gcc (GCC) 16.2.0")
C linker for the host machine: gcc ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C supports arguments -Werror=shadow: YES 
Compiler for C supports arguments -Werror=empty-body: YES 
Compiler for C supports arguments -Werror=strict-prototypes: YES 
Compiler for C supports arguments -Werror=missing-prototypes: YES 
Compiler for C supports arguments -Werror=implicit-function-declaration: YES 
Compiler for C supports arguments -Werror=format=2 -Werror=format-security -Werror=format-nonliteral: NO 
Compiler for C supports arguments -Werror=pointer-arith: YES 
Compiler for C supports arguments -Werror=init-self: YES 
Compiler for C supports arguments -Werror=missing-declarations: YES 
Compiler for C supports arguments -Werror=return-type: YES 
Compiler for C supports arguments -Werror=switch: YES 
Compiler for C supports arguments -Werror=overflow: YES 
Compiler for C supports arguments -Werror=int-conversion: YES 
Compiler for C supports arguments -Werror=parentheses: YES 
Compiler for C supports arguments -Werror=undef: YES 
Compiler for C supports arguments -Werror=incompatible-pointer-types: YES 
Compiler for C supports arguments -Werror=misleading-indentation: YES 
Compiler for C supports arguments -Werror=missing-include-dirs: YES 
Compiler for C supports arguments -Wstrict-aliasing=2: YES 
Compiler for C supports arguments -Werror=unused-result: YES 
Check usable header "sys/mount.h" : YES 
Check usable header "sys/capability.h" : YES 
Found pkg-config: YES (/nix/store/b9izmrfjp0qnnyahdwwrzdwi87s1h179-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency fuse3 found: YES 3.18.2
Run-time dependency libcrypto found: YES 3.5.8
Checking for function "getcwd" : YES 
Checking for function "memset" : YES 
Checking for function "mmap" : YES 
Checking for function "munmap" : YES 
Checking for function "strdup" : YES 
Check usable header "endian.h" : YES 
Check usable header "sys/endian.h" : NO 
Check usable header "machine/endian.h" : NO 
Checking for function "reallocarray" : YES 
Checking if "MOUNT_ATTR_IDMAP in linux/mount.h" compiles: YES 
Checking if "new mount API in sys/mount.h (fsconfig)" compiles: YES 
Checking if "new mount API in linux/mount.h (fsconfig)" compiles: YES 
Compiler for C supports arguments -fvisibility=hidden: YES 
Configuring config.h using configuration
Found pkg-config: YES (/nix/store/b9izmrfjp0qnnyahdwwrzdwi87s1h179-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency threads found: YES
Program test-units.sh found: YES (/build/source/tests/test-units.sh)
Program test-checksums.sh found: YES (/build/source/tests/test-checksums.sh)
Program test-dump-filtered.sh found: YES (/build/source/tests/test-dump-filtered.sh)
Program test-random-fuse.sh found: YES (/build/source/tests/test-random-fuse.sh)
Program test-should-fail.sh found: YES (/build/source/tests/test-should-fail.sh)
Program valgrind found: NO
Program go-md2man found: YES (/nix/store/nvvgsp1zcnnzn99vcffr7iz4awas8xfw-go-md2man-2.0.7/bin/go-md2man)
Build targets in project: 12

composefs 1.0.8

  User defined options
    auto_features: enabled
    bindir       : /nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8/bin
    buildtype    : plain
    includedir   : /nix/store/r7xjd96iqrggm91dvvv4z8d2qlb18f3b-composefs-1.0.8-dev/include
    infodir      : /nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8/share/info
    libdir       : /nix/store/rs3qln4gfm3nfc33fghgdm08s9yma8y5-composefs-1.0.8-lib/lib
    libexecdir   : /nix/store/rs3qln4gfm3nfc33fghgdm08s9yma8y5-composefs-1.0.8-lib/libexec
    localedir    : /nix/store/rs3qln4gfm3nfc33fghgdm08s9yma8y5-composefs-1.0.8-lib/share/locale
    mandir       : /nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8/share/man
    prefix       : /nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8
    sbindir      : /nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/4nsdla28c4177ssp0hlyv5l2yzj8wcba-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j4
[1/26] Compiling C object libcomposefs/libcomposefs-internal.a.p/lcfs-utils.c.o
[2/26] Linking static target libcomposefs/libcomposefs-internal.a
[3/26] Compiling C object libcomposefs/libcomposefs.so.1.4.0.p/lcfs-fsverity.c.o
[4/26] Compiling C object libcomposefs/libcomposefs.so.1.4.0.p/hash.c.o
[5/26] Compiling C object libcomposefs/libcomposefs.so.1.4.0.p/lcfs-mount.c.o
[6/26] Compiling C object tools/mount.composefs.p/mountcomposefs.c.o
[7/26] Compiling C object libcomposefs/libcomposefs.so.1.4.0.p/lcfs-writer.c.o
[8/26] Compiling C object libcomposefs/libcomposefs.so.1.4.0.p/lcfs-writer-erofs.c.o
[9/26] Compiling C object tools/mkcomposefs.p/mkcomposefs.c.o
../tools/mkcomposefs.c: In function 'split_at':
../tools/mkcomposefs.c:66:21: warning: initialization discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
   66 |         char *end = memchr(*start, split_char, *length);
      |                     ^~~~~~
../tools/mkcomposefs.c: In function 'tree_from_dump_line':
../tools/mkcomposefs.c:413:37: warning: initialization discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
  413 |         char *embedded_nul_offset = memchr(line, 0, line_len);
      |                                     ^~~~~~
[10/26] Linking target libcomposefs/libcomposefs.so.1.4.0
[11/26] Compiling C object tools/composefs-info.p/composefs-info.c.o
[12/26] Compiling C object tools/composefs-dump.p/composefs-dump.c.o
[13/26] Generating symbol file libcomposefs/libcomposefs.so.1.4.0.p/libcomposefs.so.1.4.0.symbols
[14/26] Compiling C object tools/composefs-info.p/.._libcomposefs_hash.c.o
[15/26] Compiling C object tests/test-lcfs.p/test-lcfs.c.o
[16/26] Linking target tools/mkcomposefs
[17/26] Linking target tools/mount.composefs
[18/26] Linking target tools/composefs-info
[19/26] Generating man/mount.composefs.1 with a custom command
[20/26] Generating man/mkcomposefs.1 with a custom command
[21/26] Generating man/composefs-info.1 with a custom command
[22/26] Generating man/composefs-dump.5 with a custom command
[23/26] Linking target tools/composefs-dump
[24/26] Linking target tests/test-lcfs
[25/26] Compiling C object tools/composefs-fuse.p/cfs-fuse.c.o
[26/26] Linking target tools/composefs-fuse
Running phase: checkPhase
patching script interpreter paths in ../tests/dumpdir ../tests/gendir ../tests/integration.sh ../tests/test-checksums.sh ../tests/test-dump-filtered.sh ../tests/test-lib.sh ../tests/test-random-fuse.sh ../tests/test-should-fail.sh ../tests/test-units.sh
../tests/dumpdir: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3"
../tests/gendir: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3"
../tests/integration.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
../tests/test-checksums.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
../tests/test-dump-filtered.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
../tests/test-random-fuse.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
../tests/test-should-fail.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
../tests/test-units.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash"
ninja: no work to do.
mesonCheckPhase flags: --timeout-multiplier=0
1/6 composefs:check-dump-filtered        OK              0.11s
2/6 composefs:check-units                FAIL            0.21s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=84 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/tests/test-units.sh /build/source/build/tests/../tools
 ✀  
stdout:
Test options: can_whiteout=y has_fuse=n has_fsck=y has_fsverity=n
Test test_inline: OK
Test test_objects Failed
Test test_mount_digest: OK
Test test_composefs_info_measure_files: OK
stderr:
mkcomposefs: error accessing /build/lcfs-test.ioDAyS/test_inline.UCvxeV/root: Operation not supported
mkcomposefs: error accessing /build/lcfs-test.ioDAyS/test_objects.9DQLgt/root: Operation not supported


3/6 composefs:test-lcfs                  OK              0.01s
4/6 composefs:check-should-fail          OK              0.14s
5/6 composefs:check-random-fuse          FAIL            3.61s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=116 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/tests/test-random-fuse.sh /build/source/build/tests/../tools
 ✀  
stdout:
Test options: can_whiteout=y has_fuse=n has_fsck=y has_fsverity=n
Generating root dir
Using seed '8537e6d7027ce34601e4c7964fd7c3e6'
stderr:
Traceback (most recent call last):
  File "/build/source/tests/dumpdir", line 90, in <module>
    dumpdir(args.path)
    ~~~~~~~^^^^^^^^^^^
  File "/build/source/tests/dumpdir", line 74, in dumpdir
    dumpfile(root, root)
    ~~~~~~~~^^^^^^^^^^^^
  File "/build/source/tests/dumpdir", line 56, in dumpfile
    for attr in sorted(os.listxattr(file, follow_symlinks=False)):
                       ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 95] Operation not supported: '/build/lcfs-test.MAyefA/root'


6/6 composefs:check-checksums            OK              8.71s

Summary of Failures:

2/6 composefs:check-units         FAIL            0.21s   exit status 1
5/6 composefs:check-random-fuse   FAIL            3.61s   exit status 1

Ok:                4   
Fail:              2   

Full log written to /build/source/build/meson-logs/testlog.txt
error: Cannot build '/nix/store/krl8vj0mab3wrmjlw3mg166zgzr5gi02-composefs-1.0.8.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bdj5vi1cd6dz9pzh9i11g37df9ji2h88-composefs-1.0.8
         /nix/store/r7xjd96iqrggm91dvvv4z8d2qlb18f3b-composefs-1.0.8-dev
         /nix/store/rs3qln4gfm3nfc33fghgdm08s9yma8y5-composefs-1.0.8-lib
```
### Additional context

The above log output was generated with the reproducer script from this Hydra build: https://hydra.nixos.org/build/346561522#tabs-summary. It passed on Hydra, but fails to rebuild.
```bash
curl https://hydra.nixos.org/build/346561522/reproduce | bash /dev/stdin --check
```
I'm fairly certain that this issue was introduced with https://github.com/NixOS/nix/pull/15743, which locks down the `listxattr` syscall to return `ENOTSUPP`, which confuses the composefs test suite. That was released with nix 2.35, maybe Hydra was running an older version at that point?

I'm aware that a similar issue was fixed upstream by @katexochen in https://github.com/composefs/composefs/pull/415, but I understand the upstream maintainers to prefer only executing the tests on systems that support them. Maybe we should exclude the (failing) tests in the derivation?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-1022-azure, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/jsl96gk9a16arzw0hcb0pzgnqxm9n9z3-nixpkgs/nixpkgs`

### Notify maintainers

cc @Kiskae

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567933
