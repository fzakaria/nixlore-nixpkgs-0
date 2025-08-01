From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsi686Linux.bmake`
Date: Fri, 01 Aug 2025 01:25:19 +0000
Message-ID: <430002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430002
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Make sure that you’re using a system that has the following properties:

    - Your system must not use bcachefs. If your system uses bcachefs, then there’s a chance that you’ll run into [this bug](https://github.com/koverstreet/bcachefs/issues/650). If you run into that bug, then you won’t be able to reproduce this issue.

    - Your system must have a certain number of threads. During my testing, I was able to reproduce this issue on systems that had 5, 10 and 12 threads. I was NOT able to reproduce this issue on systems that have 1, 2, 3 or 4 threads.

    If you want, you can start a virtual machine that doesn’t use bcachefs and has 5 threads by running this command:

    ```bash
    nix --extra-experimental-features 'nix-command flakes' run git+https://codeberg.org/JasonYundt/jasons-minimal-nixos-configs.git?rev=2da53d7dfab036c6e210ce8ecb666779a5189dd8#run-test-vm-ext4
    ```
2. Create a file named `i686-linux-bmake.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "eb87960a203e0c5d845745cfe904a712dc231a46";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "10qzb0hzj38qyl7mqj9azpsh4ahlysqzdzqz7czx8p84gkcjrmsg";
      };
      pkgs = import nixpkgsTarball { };
    in
    pkgs.pkgsi686Linux.bmake
    ```
    If you’re using the virtual machine from step 1, then you can use [`nano`](https://www.nano-editor.org) to create that file.

3. _(Optional)_ Build that Nix expression’s dependencies by running this command:

    ```bash
    nix-build <path to i686-linux-bmake.nix> --attr inputDerivation
    ```
    This step is totally optional, but it will likely make the log output for the next command more helpful.

4. Try to build that Nix expression by running this command:

    ```bash
    nix-build <path to i686-linux-bmake.nix>
    ```
5. If you used the virtual machine from step 1, then power it off by running this command:

    ```bash
    systemctl poweroff
    ```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[root@test-vm-ext4:~]# nix-build i686-linux-bmake.nix
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/z9qmqqmzyc21jxz9h18clc5jlwbnjk42-bmake-20250528.drv
building '/nix/store/z9qmqqmzyc21jxz9h18clc5jlwbnjk42-bmake-20250528.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/f4a51012hiy6cjm8s69n20197baspwhy-bmake-20250528.tar.gz
source root is bmake
setting SOURCE_DATE_EPOCH to timestamp 1748754481 of file "bmake/mk/newlog.sh"
Running phase: patchPhase
applying patch /nix/store/alh93qg7789azxzvx75jx6xcf335ljv3-002-dont-test-while-installing.diff
patching file boot-strap
applying patch /nix/store/207bwzp5xxsvf8sn7nq16lfr5b575k6y-003-fix-unexport-env-test.diff
patching file unit-tests/unexport-env.mk
applying patch /nix/store/qmaaibbcds3bccz8b959mz9f579mrxcp-004-unconditional-ksh-test.diff
patching file unit-tests/Makefile
Hunk #1 succeeded at 318 with fuzz 2 (offset 23 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/bghscrfsaxhrpknl5g78xx3hh9xffimd-bash-5.3p0/bin/sh"
configure flags: --prefix=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528 --bindir=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/bin --sbindir=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/sbin --includedir=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/include --mandir=/nix/store/1d1bkxxss2ns2c607vh6kbrsa27zy340-bmake-20250528-man/share/man --infodir=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/share/info --docdir=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/share/doc/bmake --libdir=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/lib --libexecdir=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/libexec --localedir=/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/share/locale --without-makefile
checking whether system has timezone Europe/Berlin... no, using UTC-1
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking for sys/time.h... yes
checking for vfork.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking for a BSD-compatible install... /nix/store/kydy55k5la95jbmyz4dh99g18d0mzglz-coreutils-9.7/bin/install -c
Using: BMAKE_PATH_MAX=1024
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for sys/param.h... yes
checking for sys/sysctl.h... no
checking for ar.h... yes
checking for err.h... yes
checking for fcntl.h... yes
checking for libgen.h... yes
checking for limits.h... yes
checking for paths.h... yes
checking for poll.h... yes
checking for ranlib.h... no
checking for regex.h... yes
checking for sys/mman.h... yes
checking for sys/select.h... yes
checking for sys/socket.h... yes
checking for sys/time.h... (cached) yes
checking for sys/uio.h... yes
checking for utime.h... yes
checking for sys/cdefs.h... yes
checking for __attribute__... yes
checking whether byte ordering is bigendian... no
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for int64_t... yes
checking for unsigned long long int... yes
checking for long long int... yes
checking for mode_t... yes
checking for off_t... yes
checking for pid_t... yes
checking for size_t... yes
checking for uint32_t... yes
checking for gcc options needed to detect all undeclared functions... none needed
checking whether sys_siglist is declared... no
checking whether struct tm is in sys/time.h or time.h... time.h
checking for sig_atomic_t... yes
checking for fork... yes
checking for vfork... yes
checking for vprintf... yes
checking for working fork... yes
checking for working vfork... (cached) yes
checking for wait3 that fills in rusage... yes
checking for err... yes
checking for errx... yes
checking for getcwd... yes
checking for getenv... yes
checking for getwd... yes
checking for killpg... yes
checking for putenv... yes
checking for select... yes
checking for setenv... yes
checking for setpgid... yes
checking for setrlimit... yes
checking for setsid... yes
checking for sigaddset... yes
checking for sigpending... yes
checking for sigprocmask... yes
checking for sigsetmask... yes
checking for sigsuspend... yes
checking for sigvec... no
checking for snprintf... yes
checking for strerror... yes
checking for stresep... no
checking for strftime... yes
checking for strsep... yes
checking for strtod... yes
checking for strtol... yes
checking for strtoll... yes
checking for strtoul... yes
checking for sysctl... no
checking for unsetenv... yes
checking for vsnprintf... yes
checking for wait3... yes
checking for wait4... yes
checking for waitpid... yes
checking for warn... yes
checking for warnx... yes
checking for getopt... yes
checking for realpath... yes
checking for dirname... yes
checking for sigaction... yes
checking for stresep... (cached) no
checking for strlcpy... yes
checking for emalloc in -lutil... no
checking whether stat file-mode macros are broken... no
checking if compiler supports __func__
checking if diff -u works... yes
checking for MACHINE & MACHINE_ARCH...
defaults: MACHINE=i686, MACHINE_ARCH=i386
Using: MACHINE=i686, MACHINE_ARCH=i386
Using: MKSRC=${srcdir}/mk
configure: creating ./config.status
config.status: creating Makefile.config
config.status: creating unit-tests/Makefile.config
config.status: creating make-bootstrap.sh
config.status: creating config.h

You can now run

        sh ./make-bootstrap.sh

to produce a fully functional bmake.

Running phase: buildPhase
NOTE: default prefix=
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -DMAKE_VERSION="20250528" -DMACHINE="i686" -DMACHINE_ARCH="i386" -DMAKE_OS="" -D_PATH_DEFSYSPATH="/nix/store/i47scvs40ck0ppwp7x83vn0k0aahnv08-bmake-20250528/share/mk" -o main.o /build/bmake/main.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o arch.o /build/bmake/arch.c
/build/bmake/arch.c: In function 'ArchStatMember.constprop':
/build/bmake/arch.c:450:62: warning: '%s' directive output may be truncated writing between 16 and 2147483645 bytes into a region of size 16 [-Wformat-truncation=]
  450 |                                 snprintf(copy, sizeof copy, "%s", member);
      |                                                              ^~
In file included from /nix/store/b3bz5wpnhz88cnhfyq1h505431w0j1rp-glibc-2.40-66-dev/include/stdio.h:970,
                 from /build/bmake/make.h:95,
                 from /build/bmake/arch.c:146:
In function 'snprintf',
    inlined from 'ArchStatMember.constprop' at /build/bmake/arch.c:450:5:
/nix/store/b3bz5wpnhz88cnhfyq1h505431w0j1rp-glibc-2.40-66-dev/include/bits/stdio2.h:68:10: note: '__builtin_snprintf' output between 17 and 2147483646 bytes into a destination of size 16
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o buf.o /build/bmake/buf.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o compat.o /build/bmake/compat.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o cond.o /build/bmake/cond.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o dir.o /build/bmake/dir.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o for.o /build/bmake/for.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o hash.o /build/bmake/hash.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o lst.o /build/bmake/lst.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o make.o /build/bmake/make.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o make_malloc.o /build/bmake/make_malloc.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o metachar.o /build/bmake/metachar.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o parse.o /build/bmake/parse.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o sigcompat.o /build/bmake/sigcompat.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o str.o /build/bmake/str.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o suff.o /build/bmake/suff.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o targ.o /build/bmake/targ.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o trace.o /build/bmake/trace.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o var.o /build/bmake/var.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o util.o /build/bmake/util.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o stresep.o /build/bmake/stresep.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o meta.o /build/bmake/meta.c
gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o job.o /build/bmake/job.c
gcc -o bmake main.o job.o meta.o arch.o buf.o compat.o cond.o dir.o for.o hash.o lst.o make.o make_malloc.o metachar.o parse.o sigcompat.o str.o suff.o targ.o trace.o var.o util.o stresep.o
Running phase: checkPhase
NOTE: default prefix=
cd /build/bmake/unit-tests &&  MAKEFLAGS= /build/bmake/bmake -r -m / test
bmake[1]: /build/bmake/unit-tests/Makefile:534: warning: Skipping broken tests: directive-export directive-export-gmake opt-keep-going-indirect varmod-localtime
#      test  cmd-errors
#      test  cmd-errors-jobs
#      test  cmd-errors-lint
#      test  cmd-interrupt
#      test  cmdline
#      test  cmdline-redirect-stdin
#      test  cmdline-undefined
#      test  comment
#      test  compat-error
#      test  cond-cmp-numeric
#      test  cond-cmp-numeric-eq
#      test  cond-cmp-numeric-ge
#      test  cond-cmp-numeric-gt
#      test  cond-cmp-numeric-le
#      test  cond-cmp-numeric-lt
#      test  cond-cmp-numeric-ne
#      test  cond-cmp-string
#      test  cond-cmp-unary
#      test  cond-eof
#      test  cond-func
#      test  cond-func-commands
#      test  cond-func-defined
#      test  cond-func-empty
#      test  cond-func-exists
#      test  cond-func-make
#      test  cond-func-make-main
#      test  cond-func-target
#      test  cond-late
#      test  cond-op
#      test  cond-op-and
#      test  cond-op-and-lint
#      test  cond-op-not
#      test  cond-op-or
#      test  cond-op-or-lint
#      test  cond-op-parentheses
#      test  cond-short
#      test  cond-token-number
#      test  cond-token-plain
#      test  cond-token-string
#      test  cond-token-var
#      test  cond-undef-lint
#      test  counter
#      test  counter-append
#      test  dep
#      test  dep-colon
#      test  dep-colon-bug-cross-file
#      test  dep-double-colon
#      test  dep-double-colon-indep
#      test  dep-duplicate
#      test  dep-exclam
#      test  dep-none
#      test  dep-op-missing
#      test  dep-percent
#      test  dep-var
#      test  dep-wildcards
#      test  depsrc
#      test  depsrc-end
#      test  depsrc-exec
#      test  depsrc-ignore
#      test  depsrc-made
#      test  depsrc-make
#      test  depsrc-meta
#      test  depsrc-nometa
#      test  depsrc-nometa_cmp
#      test  depsrc-nopath
#      test  depsrc-notmain
#      test  depsrc-optional
#      test  depsrc-phony
#      test  depsrc-precious
#      test  depsrc-recursive
#      test  depsrc-silent
#      test  depsrc-use
#      test  depsrc-usebefore
#      test  depsrc-usebefore-double-colon
#      test  depsrc-wait
#      test  deptgt
#      test  deptgt-begin
#      test  deptgt-begin-fail
#      test  deptgt-begin-fail-indirect
#      test  deptgt-default
#      test  deptgt-delete_on_error
#      test  deptgt-end
#      test  deptgt-end-fail
#      test  deptgt-end-fail-all
#      test  deptgt-end-fail-indirect
#      test  deptgt-end-jobs
#      test  deptgt-error
#      test  deptgt-ignore
#      test  deptgt-interrupt
#      test  deptgt-main
#      test  deptgt-makeflags
#      test  deptgt-no_parallel
#      test  deptgt-nopath
#      test  deptgt-notparallel
#      test  deptgt-objdir
#      test  deptgt-order
#      test  deptgt-path
#      test  deptgt-path-suffix
#      test  deptgt-phony
#      test  deptgt-posix
#      test  deptgt-precious
#      test  deptgt-shell
#      test  deptgt-silent
#      test  deptgt-silent-jobs
#      test  deptgt-stale
#      test  deptgt-suffixes
#      test  dir
#      test  dir-expand-path
#      test  directive
#      test  directive-dinclude
#      test  directive-elif
#      test  directive-elifdef
#      test  directive-elifmake
#      test  directive-elifndef
#      test  directive-elifnmake
#      test  directive-else
#      test  directive-endfor
#      test  directive-endif
#      test  directive-error
#      test  directive-export-env
#      test  directive-export-impl
#      test  directive-export-literal
#      test  directive-for
#      test  directive-for-break
#      test  directive-for-empty
#      test  directive-for-errors
#      test  directive-for-escape
#      test  directive-for-generating-endif
#      test  directive-for-if
#      test  directive-for-lines
#      test  directive-for-null
#      test  directive-hyphen-include
#      test  directive-if
#      test  directive-if-nested
#      test  directive-ifdef
#      test  directive-ifmake
#      test  directive-ifndef
#      test  directive-ifnmake
#      test  directive-include
#      test  directive-include-fatal
#      test  directive-include-guard
#      test  directive-info
#      test  directive-misspellings
#      test  directive-sinclude
#      test  directive-undef
#      test  directive-unexport
#      test  directive-unexport-env
#      test  directive-warning
#      test  dollar
#      test  doterror
#      test  dotwait
#      test  error
#      test  export
#      test  export-all
#      test  export-env
#      test  export-variants
#      test  gnode-submake
#      test  hanoi-include
#      test  impsrc
#      test  include-main
#      test  job-flags
#      test  job-output-long-lines
#      test  job-output-null
#      test  jobs-empty-commands
#      test  jobs-empty-commands-error
#      test  jobs-error-indirect
#      test  jobs-error-nested
#      test  jobs-error-nested-make
#      test  lint
#      test  make-exported
#      test  meta-cmd-cmp
#      test  moderrs
#      test  modmisc
#      test  objdir-writable
#      test  opt
#      test  opt-backwards
#      test  opt-chdir
#      test  opt-debug
#      test  opt-debug-all
#      test  opt-debug-archive
#      test  opt-debug-curdir
#      test  opt-debug-cond
#      test  opt-debug-dir
#      test  opt-debug-errors
#      test  opt-debug-errors-jobs
#      test  opt-debug-file
#      test  opt-debug-for
#      test  opt-debug-graph1
#      test  opt-debug-graph2
#      test  opt-debug-graph3
#      test  opt-debug-hash
#      test  opt-debug-jobs
#      test  opt-debug-lint
#      test  opt-debug-loud
#      test  opt-debug-meta
#      test  opt-debug-making
#      test  opt-debug-no-rm
#      test  opt-debug-parse
#      test  opt-debug-suff
#      test  opt-debug-targets
#      test  opt-debug-varraw
#      test  opt-debug-var
#      test  opt-debug-x-trace
#      test  opt-define
#      test  opt-env
#      test  opt-file
#      test  opt-ignore
#      test  opt-include-dir
#      test  opt-jobs
#      test  opt-jobs-internal
#      test  opt-jobs-no-action
#      test  opt-keep-going
#      test  opt-keep-going-multiple
#      test  opt-m-include-dir
#      test  opt-no-action
#      test  opt-no-action-at-all
#      test  opt-no-action-runflags
#      test  opt-no-action-touch
#      test  opt-query
#      test  opt-raw
#      test  opt-silent
#      test  opt-touch
#      test  opt-touch-jobs
#      test  opt-tracefile
#      test  opt-var-expanded
#      test  opt-var-literal
#      test  opt-version
#      test  opt-warnings-as-errors
#      test  opt-where-am-i
#      test  opt-x-reduce-exported
#      test  order
#      test  parse
#      test  parse-var
#      test  phony-end
#      test  posix
#      test  posix-execution
#      test  posix-expansion
#      test  posix-varassign
#      test  recursive
#      test  sh
#      test  sh-dots
#      test  sh-errctl
#      test  sh-flags
#      test  sh-jobs
#      test  sh-jobs-error
#      test  sh-leading-at
#      test  sh-leading-hyphen
#      test  sh-leading-plus
#      test  sh-meta-chars
#      test  sh-multi-line
#      test  sh-single-line
#      test  shell-csh
#      test  shell-custom
#      test  shell-ksh
#      test  shell-sh
#      test  suff
#      test  suff-add-later
#      test  suff-clear-regular
#      test  suff-clear-single
#      test  suff-incomplete
#      test  suff-lookup
#      test  suff-main
#      test  suff-main-several
#      test  suff-phony
#      test  suff-rebuild
#      test  suff-self
#      test  suff-transform-debug
#      test  suff-transform-endless
#      test  suff-transform-expand
#      test  suff-transform-select
#      test  suff-use
#      test  sunshcmd
#      test  ternary
#      test  unexport
#      test  unexport-env
#      test  use-inference
#      test  var-readonly
#      test  var-scope
#      test  var-scope-cmdline
#      test  var-scope-env
#      test  var-scope-global
#      test  var-scope-local
#      test  var-scope-local-legacy
#      test  var-eval-short
#      test  var-op
#      test  var-op-append
#      test  var-op-assign
#      test  var-op-default
#      test  var-op-expand
#      test  var-op-shell
#      test  var-op-sunsh
#      test  var-recursive
#      test  varcmd
#      test  vardebug
#      test  varfind
#      test  varmisc
#      test  varmod
#      test  varmod-assign
#      test  varmod-assign-shell
#      test  varmod-defined
#      test  varmod-edge
#      test  varmod-exclam-shell
#      test  varmod-extension
#      test  varmod-gmtime
#      test  varmod-hash
#      test  varmod-head
#      test  varmod-ifelse
#      test  varmod-indirect
#      test  varmod-l-name-to-value
#      test  varmod-loop
#      test  varmod-loop-delete
#      test  varmod-loop-varname
#      test  varmod-match
#      test  varmod-match-escape
#      test  varmod-mtime
#      test  varmod-no-match
#      test  varmod-order
#      test  varmod-order-numeric
#      test  varmod-order-reverse
#      test  varmod-order-shuffle
#      test  varmod-order-string
#      test  varmod-path
#      test  varmod-quote
#      test  varmod-quote-dollar
#      test  varmod-range
#      test  varmod-remember
#      test  varmod-root
#      test  varmod-select-words
#      test  varmod-shell
#      test  varmod-subst
#      test  varmod-subst-regex
#      test  varmod-sun-shell
#      test  varmod-sysv
#      test  varmod-tail
#      test  varmod-to-abs
#      test  varmod-to-lower
#      test  varmod-to-many-words
#      test  varmod-to-one-word
#      test  varmod-to-separator
#      test  varmod-to-title
#      test  varmod-to-upper
#      test  varmod-undefined
#      test  varmod-unique
#      test  varname
#      test  varname-dollar
#      test  varname-dot-alltargets
#      test  varname-dot-curdir
#      test  varname-dot-includes
#      test  varname-dot-includedfromdir
#      test  varname-dot-includedfromfile
#      test  varname-dot-libs
#      test  varname-dot-make-dependfile
#      test  varname-dot-make-expand_variables
#      test  varname-dot-make-exported
#      test  varname-dot-make-jobs
#      test  varname-dot-make-jobs-prefix
#      test  varname-dot-make-level
#      test  varname-dot-make-makefile_preference
#      test  varname-dot-make-makefiles
#      test  varname-dot-make-meta-bailiwick
#      test  varname-dot-make-meta-created
#      test  varname-dot-make-meta-files
#      test  varname-dot-make-meta-prefix
#      test  varname-dot-make-mode
#      test  varname-dot-make-pid
#      test  varname-dot-make-ppid
#      test  varname-dot-make-save_dollars
#      test  varname-dot-makeflags
#      test  varname-dot-makeoverrides
#      test  varname-dot-newline
#      test  varname-dot-objdir
#      test  varname-dot-parsedir
#      test  varname-dot-parsefile
#      test  varname-dot-path
#      test  varname-dot-shell
#      test  varname-dot-suffixes
#      test  varname-dot-targets
#      test  varname-empty
#      test  varname-make
#      test  varname-make_print_var_on_error
#      test  varname-make_print_var_on_error-jobs
#      test  varname-makefile
#      test  varname-makeflags
#      test  varname-pwd
#      test  varname-vpath
#      test  varparse-dynamic
#      test  varparse-errors
#      test  varparse-mod
#      test  varparse-undef-partial
--- /build/bmake/unit-tests/varname-dot-make-jobs.exp   2023-09-09 01:35:12.000000000 +0000
+++ varname-dot-make-jobs.out   2025-08-24 21:31:44.851000000 +0000
@@ -1,3 +1,4 @@
+5 != 6
 undefined
 1
 --- echo ---
Failed tests: varname-dot-make-jobs
*** Error code 1

Stop.
bmake[1]: stopped making "test" in /build/bmake/unit-tests
*** Error code 1

Stop.
bmake: stopped making "test" in /build/bmake
error: builder for '/nix/store/z9qmqqmzyc21jxz9h18clc5jlwbnjk42-bmake-20250528.drv' failed with exit code 1

[root@test-vm-ext4:~]# 
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.20250729.1f08a4d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `not found`

### Notify maintainers

@thoughtpolice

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430002
