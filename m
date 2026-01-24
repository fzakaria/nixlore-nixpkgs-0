From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dovecot
Date: Sat, 24 Jan 2026 03:43:41 +0000
Message-ID: <483259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483259
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Enter the Nix REPL.
```bash
nix repl
```
2. Get the latest stable nixos.
``` nix
:lf github:NixOS/nixpkgs/nixos-25.11
```
3. Try to cross-compile `dovecot` for `aarch64` from `x86_64`.
```nix
:b legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.dovecot
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hxmlcizb7c5z2i7cxlv1zz10y08k7nyi-dovecot-2.3.21.1.tar.gz
source root is dovecot-2.3.21.1
setting SOURCE_DATE_EPOCH to timestamp 1723545504 of file "dovecot-2.3.21.1/src/config/all-settings.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/pxk2rsz0gbfwc244m8qxwz34f2njf8p4-load-extended-modules.patch
patching file src/config/config-parser.h
applying patch /nix/store/s0ii1byv7ygf4y93yp9rdrkdy4wy58zs-Support-openssl-3.0.patch
patching file src/lib-dcrypt/dcrypt-openssl.c
applying patch /nix/store/51pnf4zq1albb54ap9k1b3w16w1qdb60-dovecot-test-data-stack-drop-bogus-assertion.patch
patching file src/lib/test-data-stack.c
patching script interpreter paths in src/lib-smtp/test-bin/sendmail-exit-1.sh src/lib-smtp/test-bin/sendmail-suc>
src/lib-smtp/test-bin/sendmail-exit-1.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/j8645ynd>
src/lib-smtp/test-bin/sendmail-success.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/j8645yn>
patching script interpreter paths in src/config/settings-get.pl
src/config/settings-get.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/j1scam1h5xmp>
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bas>
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/yp7j8k43iyqbjlplnb875b3cg3i6>
checking for a BSD-compatible install... /nix/store/iiishysy5bzkjrawxl4rld1s04qj0k0c-coreutils-9.8/bin/install -c
checking whether build environment is sane... yes
checking for aarch64-unknown-linux-gnu-strip... aarch64-unknown-linux-gnu-strip
checking for a thread-safe mkdir -p... /nix/store/iiishysy5bzkjrawxl4rld1s04qj0k0c-coreutils-9.8/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking pkg-config is at least version 0.9.0... yes
checking for SYSTEMD... yes
checking for systemd unit directory... /nix/store/yp7j8k43iyqbjlplnb875b3cg3i65i8m-dovecot-aarch64-unknown-linux>
checking whether make supports the include directive... yes (GNU style)
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to accept ISO C89... none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking dependency style of aarch64-unknown-linux-gnu-gcc... none
checking for library containing strerror... none required
checking for aarch64-unknown-linux-gnu-gcc... (cached) aarch64-unknown-linux-gnu-gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... (cached) yes
checking for aarch64-unknown-linux-gnu-gcc option to accept ISO C89... (cached) none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... (cached) yes
checking dependency style of aarch64-unknown-linux-gnu-gcc... (cached) none
checking how to run the C preprocessor... aarch64-unknown-linux-gnu-gcc -E
checking whether we are using the GNU C++ compiler... yes
checking whether aarch64-unknown-linux-gnu-g++ accepts -g... yes
checking dependency style of aarch64-unknown-linux-gnu-g++... none
checking for aarch64-unknown-linux-gnu-flex... no
checking for flex... flex
configure: WARNING: using cross tools not prefixed with host triplet
checking for aarch64-unknown-linux-gnu-bison... no
checking for bison... bison
checking for grep that handles long lines and -e... /nix/store/737jwbhw8ji13x9s88z3wpp8pxaqla92-gnugrep-3.12/bin>
checking for egrep... /nix/store/737jwbhw8ji13x9s88z3wpp8pxaqla92-gnugrep-3.12/bin/grep -E
checking for ANSI C header files... yes
checking for inline... inline
checking build system type... x86_64-unknown-linux-gnu
checking host system type... aarch64-unknown-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/rm3yhwgahfrmshmcrv6cr28x4rz7881s-gnused-4.9/bin/s>
checking for fgrep... /nix/store/737jwbhw8ji13x9s88z3wpp8pxaqla92-gnugrep-3.12/bin/grep -F
checking for ld used by aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-ld
checking if the linker (aarch64-unknown-linux-gnu-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... aarch64-unknown-linux-gnu-nm
checking the name lister (aarch64-unknown-linux-gnu-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-unknown-linux-gnu file names to aarch64-unknown-linux-gnu format... func_convert_>
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for aarch64-unknown-linux-gnu-ld option to reload object files... -r
checking for aarch64-unknown-linux-gnu-objdump... aarch64-unknown-linux-gnu-objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for aarch64-unknown-linux-gnu-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for aarch64-unknown-linux-gnu-ar... aarch64-unknown-linux-gnu-ar
checking for archiver @FILE support... @
checking for aarch64-unknown-linux-gnu-strip... (cached) aarch64-unknown-linux-gnu-strip
checking for aarch64-unknown-linux-gnu-ranlib... aarch64-unknown-linux-gnu-ranlib
checking command to parse aarch64-unknown-linux-gnu-nm output from aarch64-unknown-linux-gnu-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/iiishysy5bzkjrawxl4rld1s04qj0k0c-coreutils-9.8/bin/dd
checking how to truncate binary pipes... /nix/store/iiishysy5bzkjrawxl4rld1s04qj0k0c-coreutils-9.8/bin/dd bs=409>
checking for aarch64-unknown-linux-gnu-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if aarch64-unknown-linux-gnu-gcc supports -fno-rtti -fno-exceptions... no
checking for aarch64-unknown-linux-gnu-gcc option to produce PIC... -fPIC -DPIC
checking if aarch64-unknown-linux-gnu-gcc PIC flag -fPIC -DPIC works... yes
checking if aarch64-unknown-linux-gnu-gcc static flag -static works... no
checking if aarch64-unknown-linux-gnu-gcc supports -c -o file.o... yes
checking if aarch64-unknown-linux-gnu-gcc supports -c -o file.o... (cached) yes
checking whether the aarch64-unknown-linux-gnu-gcc linker (aarch64-unknown-linux-gnu-ld) supports shared librari>
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... aarch64-unknown-linux-gnu-g++ -E
checking for ld used by aarch64-unknown-linux-gnu-g++... aarch64-unknown-linux-gnu-ld
checking if the linker (aarch64-unknown-linux-gnu-ld) is GNU ld... yes
checking whether the aarch64-unknown-linux-gnu-g++ linker (aarch64-unknown-linux-gnu-ld) supports shared librari>
/nix/store/737jwbhw8ji13x9s88z3wpp8pxaqla92-gnugrep-3.12/bin/grep: warning: stray \ before -
checking for aarch64-unknown-linux-gnu-g++ option to produce PIC... -fPIC -DPIC
checking if aarch64-unknown-linux-gnu-g++ PIC flag -fPIC -DPIC works... yes
checking if aarch64-unknown-linux-gnu-g++ static flag -static works... no
checking if aarch64-unknown-linux-gnu-g++ supports -c -o file.o... yes
checking if aarch64-unknown-linux-gnu-g++ supports -c -o file.o... (cached) yes
checking whether the aarch64-unknown-linux-gnu-g++ linker (aarch64-unknown-linux-gnu-ld) supports shared librari>
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for ld... aarch64-unknown-linux-gnu-ld
checking if the linker (aarch64-unknown-linux-gnu-ld) is GNU ld... yes
checking for shared library run path origin... done
checking 32-bit host C ABI... no
checking for ELF binary format... yes
checking for the common suffixes of directories in the library search path... lib,lib,lib
checking for iconv... yes
checking for working iconv... guessing yes
checking for iconv declaration...
         extern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesle>
checking for strings.h... (cached) yes
checking for stdint.h... (cached) yes
checking for unistd.h... (cached) yes
checking dirent.h usability... yes
checking dirent.h presence... yes
checking for dirent.h... yes
checking malloc.h usability... yes
checking malloc.h presence... yes
checking for malloc.h... yes
checking sys/uio.h usability... yes
checking sys/uio.h presence... yes
checking for sys/uio.h... yes
checking sys/sysmacros.h usability... yes
checking sys/sysmacros.h presence... yes
checking for sys/sysmacros.h... yes
checking sys/resource.h usability... yes
checking sys/resource.h presence... yes
checking for sys/resource.h... yes
checking sys/select.h usability... yes
checking sys/select.h presence... yes
checking for sys/select.h... yes
checking libgen.h usability... yes
checking libgen.h presence... yes
checking for libgen.h... yes
checking sys/quota.h usability... yes
checking sys/quota.h presence... yes
checking for sys/quota.h... yes
checking sys/fs/ufs_quota.h usability... no
checking sys/fs/ufs_quota.h presence... no
checking for sys/fs/ufs_quota.h... no
checking ufs/ufs/quota.h usability... no
checking ufs/ufs/quota.h presence... no
checking for ufs/ufs/quota.h... no
checking jfs/quota.h usability... no
checking jfs/quota.h presence... no
checking for jfs/quota.h... no
checking quota.h usability... no
checking quota.h presence... no
checking for quota.h... no
checking sys/fs/quota_common.h usability... no
checking sys/fs/quota_common.h presence... no
checking for sys/fs/quota_common.h... no
checking mntent.h usability... yes
checking mntent.h presence... yes
checking for mntent.h... yes
checking sys/mnttab.h usability... no
checking sys/mnttab.h presence... no
checking for sys/mnttab.h... no
checking sys/event.h usability... no
checking sys/event.h presence... no
checking for sys/event.h... no
checking sys/time.h usability... yes
checking sys/time.h presence... yes
checking for sys/time.h... yes
checking sys/mkdev.h usability... no
checking sys/mkdev.h presence... no
checking for sys/mkdev.h... no
checking linux/dqblk_xfs.h usability... yes
checking linux/dqblk_xfs.h presence... yes
checking for linux/dqblk_xfs.h... yes
checking xfs/xqm.h usability... no
checking xfs/xqm.h presence... no
checking for xfs/xqm.h... no
checking execinfo.h usability... yes
checking execinfo.h presence... yes
checking for execinfo.h... yes
checking ucontext.h usability... yes
checking ucontext.h presence... yes
checking for ucontext.h... yes
checking malloc_np.h usability... no
checking malloc_np.h presence... no
checking for malloc_np.h... no
checking sys/utsname.h usability... yes
checking sys/utsname.h presence... yes
checking for sys/utsname.h... yes
checking sys/vmount.h usability... no
checking sys/vmount.h presence... no
checking for sys/vmount.h... no
checking for sys/utsname.h... (cached) yes
checking glob.h usability... yes
checking glob.h presence... yes
checking for glob.h... yes
checking linux/falloc.h usability... yes
checking linux/falloc.h presence... yes
checking for linux/falloc.h... yes
checking ucred.h usability... no
checking ucred.h presence... no
checking for ucred.h... no
checking sys/ucred.h usability... no
checking sys/ucred.h presence... no
checking for sys/ucred.h... no
checking crypt.h usability... no
checking crypt.h presence... no
checking for crypt.h... no
checking whether aarch64-unknown-linux-gnu-gcc is clang 3.3+... no
checking whether C compiler handles -Werror -Wunknown-warning-option... no
checking for linker option to include whole archive... -Wl,--whole-archive
checking Whether to enable hardening... yes
checking whether C compiler handles -pie... yes
checking whether C compiler handles -fstack-protector-strong... yes
checking whether C compiler handles -O2 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2... yes
checking whether C compiler handles -mfunction-return=keep... no
checking whether C compiler handles -mindirect-branch=keep... no
checking for how to force completely read-only GOT table... -Wl,-z -Wl,relro -Wl,-z -Wl,now
checking whether we want undefined behaviour sanitizer... no
checking for library containing inet_aton... none required
checking for library containing gethostbyname... none required
checking for library containing socket... none required
checking for library containing gethostent... none required
checking for library containing fdatasync... none required
checking for cap_init in -lcap... yes
checking sys/random.h usability... yes
checking sys/random.h presence... yes
checking for sys/random.h... yes
checking for getrandom... yes
checking whether getrandom is declared... yes
checking for arc4random_buf... yes
checking for fcntl... yes
checking for flock... yes
checking for lockf... yes
checking for inet_aton... yes
checking for sigaction... yes
checking for getpagesize... yes
checking for madvise... yes
checking for strcasecmp... yes
checking for stricmp... no
checking for vsyslog... yes
checking for writev... yes
checking for pread... yes
checking for uname... yes
checking for setrlimit... yes
checking for setproctitle... no
checking for seteuid... yes
checking for setreuid... yes
checking for setegid... yes
checking for setresgid... yes
checking for getmntinfo... no
checking for setpriority... yes
checking for quotactl... yes
checking for getmntent... yes
checking for kqueue... no
checking for kevent... no
checking for backtrace_symbols... yes
checking for walkcontext... no
checking for dirfd... yes
checking for clearenv... yes
checking for malloc_usable_size... yes
checking for glob... yes
checking for fallocate... yes
checking for posix_fadvise... yes
checking for getpeereid... no
checking for getpeerucred... no
checking for inotify_init... yes
checking for timegm... yes
checking for struct sockpeercred... no
checking for library containing clock_gettime... none required
checking for typeof... yes
checking whether we can use epoll... (cached) yes
checking whether we can use inotify... "yes"
checking whether we have glibc... yes
checking whether posix_fallocate() works... (cached) no
checking whether OS supports plugin dependencies... yes
checking size of int... 4
checking size of long... 8
checking size of void *... 8
checking size of long long... 8
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for _Bool... yes
checking for uoff_t... no
checking type of off_t... long
checking whether size_t is signed... (cached) no
checking type of size_t... unsigned long
checking for inttypes.h... (cached) yes
checking for stdint.h... (cached) yes
checking for uintmax_t... yes
checking for uint_fast32_t... yes
checking for socklen_t... yes
checking for /dev/urandom... yes
checking for tm_gmtoff... yes
checking how large time_t values gmtime() accepts... (cached) 64
checking type of time_t... long
checking if we can use C99 static in array sizes... yes
checking if we can use C99-like flexible array members... yes
checking for struct iovec... yes
checking whether dev_t is struct... no
checking whether RLIMIT_AS exists... yes
checking whether RLIMIT_NPROC exists... yes
checking whether RLIMIT_CORE exists... yes
checking whether PR_SET_DUMPABLE exists... yes
checking Linux compatible mremap()... yes
checking whether shared mmaps get updated by write()s... (cached) yes
checking whether fd passing works... (cached) yes
checking for sendfile in -lsendfile... no
checking Linux compatible sendfile()... yes
checking FreeBSD compatible sendfile()... no
checking if we should use _XPG6 macro for crypt()... no
checking for crypt... no
checking for crypt in -lcrypt... no
configure: error: crypt() wasn't found
```

### Additional context

The build fails as `configure: error: crypt() wasn't found`. Adding `libxcrypt` to the `buildInputs` addresses the error.

Based on the `Hydra` build logs on native `x86_64-linux` and `aarch64-linux`, `crypt` is found in `-lcrypt`, see logs below.
```
checking for crypt... no
checking for crypt in -lcrypt... yes
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 25.11 (Xantusia), 25.11.20260122.078d69f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ws6jqxhhvy2nzjqmp7h8a1546ygrsfk6-source`

### Notify maintainers

@fpletz @globin @dasJ @Conni2461 @helsinki-Jo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483259
