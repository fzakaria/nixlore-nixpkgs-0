From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux: cannot build tmux on nix darwin system
Date: Tue, 25 Aug 2026 04:14:00 +0000
Message-ID: <556304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556304
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

tmux package fail to build upon updating nixpkgs rev to: `174eb786fb68e3a13e4e535a3deea479a0c07a6a`

### Steps to reproduce

On nix darwin system, points nixpkgs.url to nixpkgs-unstable branch. Add tmux as a pkg to environment.systemPackages.
Run `nix flake update --flake` then `darwin-rebuild switch --flake`.
Observe that darwin-rebuild fails with error:
```
error: Cannot build '/nix/store/2dj6ncpb30jfbgqx7njkk2imbxdiphnc-tmux-3.7c.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c
         /nix/store/b7mkqiz1vhhmzwxqjvrz2nacwhfswq3l-tmux-3.7c-man
       Last 25 log lines:
       > checking whether daemon is declared... yes
       > checking for stravis... yes
       > checking if strnvis is broken... yes
       > checking for library containing fdforkpty... no
       > checking for library containing forkpty... none required
       > checking for library containing kinfo_getfile... no
       > checking whether TAILQ_CONCAT is declared... yes
       > checking whether TAILQ_PREV is declared... yes
       > checking whether TAILQ_REPLACE is declared... no
       > checking for __progname... yes
       > checking for program_invocation_short_name... no
       > checking whether PR_SET_NAME is declared... no
       > checking whether SO_PEERCRED is declared... no
       > checking whether F_CLOSEM is declared... no
       > checking for /proc/$$... no
       > checking TERM... tmux-256color
       > checking platform... darwin
       > configure:
       > configure:      macOS calloc(3) appears not to correctly
       > configure:     zero allocations in some circumstances;
       > configure:      to avoid this, configuring with
       > configure:      --enable-jemalloc is recommended. To build
       > configure:           without anyway, use --disable-jemalloc
       > configure:
       > configure: error: must give --enable-jemalloc or --disable-jemalloc
       For full logs, run:
         nix log /nix/store/2dj6ncpb30jfbgqx7njkk2imbxdiphnc-tmux-3.7c.drv
error: Cannot build '/nix/store/xdp598qj50s7jls6h6cw9svr3ybdwc8g-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dxw456h2q9pbnm6dcjlf6lx5vi3z3irq-system-applications
error: Cannot build '/nix/store/rvc7ryijk5y00v8fiihfhvxyg9m4a2fx-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/59aqiysr98nmvnsxacgr24xmv7gjr489-system-path
error: Cannot build '/nix/store/xjmi1aznw0w3rg2jfj6zxvw19ni2adbv-darwin-system-26.11.4cff07d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/48wf1s6kzrbyhn9qavv8w62nkd1z29dw-darwin-system-26.11.4cff07d
```

### Expected behaviour

`darwin-rebuild switch --flake` should finish successfully 

### Screenshots

_No response_

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5blj3g3np8glz2fasm54y8hh5khfncpm-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: no obvious need to run autopoint
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: creating directory etc
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: configure.ac: no need to run autopoint (confirmed)
autoreconf: running: /nix/store/vmfwxc0dbyrxqmrlq1y661cv2hmhkj9s-autoconf-2.73/bin/autoconf --force
autoreconf: configure.ac: not running autoheader: no config headers
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:45: installing 'etc/compile'
configure.ac:10: installing 'etc/config.guess'
configure.ac:10: installing 'etc/config.sub'
configure.ac:8: installing 'etc/install-sh'
configure.ac:8: installing 'etc/missing'
Makefile.am: installing 'etc/depcomp'
configure.ac: installing 'etc/ylwrap'
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./etc/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./etc/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/szpwxfkbnw35ayiav64w8vxipsf6viwl-bash-5.3p15/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c --bindir=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c/bin --sbindir=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c/sbin --includedir=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c/include --mandir=/nix/store/b7mkqiz1vhhmzwxqjvrz2nacwhfswq3l-tmux-3.7c-man/share/man --infodir=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c/share/info --docdir=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c/share/doc/tmux --libdir=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c/lib --libexecdir=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c/libexec --localedir=/nix/store/1786xsac5327f0yg7k4dwi1b91wilmci-tmux-3.7c/share/locale --sysconfdir=/etc --localstatedir=/var --enable-sixel --enable-utf8proc
checking for a BSD-compatible install... /nix/store/0y55d4qc8fmdhmn3c890m0zbaksprycj-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/0y55d4qc8fmdhmn3c890m0zbaksprycj-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '361' is supported by ustar format... yes
checking whether GID '350' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking build system type... aarch64-apple-darwin25.6.0
checking host system type... aarch64-apple-darwin25.6.0
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C23 features... -std=gnu23
checking whether clang -std=gnu23 understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of clang -std=gnu23... none
checking for gcc... (cached) clang
checking whether the compiler supports GNU C... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to enable C23 features... (cached) -std=gnu23
checking whether clang -std=gnu23 understands -c and -o together... (cached) yes
checking dependency style of clang -std=gnu23... (cached) none
checking how to run the C preprocessor... clang -std=gnu23 -E
checking for grep that handles long lines and -e... /nix/store/xxh531z8m7qwy06jw7iqcvscxwcba7s5-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/xxh531z8m7qwy06jw7iqcvscxwcba7s5-gnugrep-3.12/bin/grep -E
checking for bison... bison -y
checking pkg-config is at least version 0.9.0... yes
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
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for egrep -e... (cached) /nix/store/xxh531z8m7qwy06jw7iqcvscxwcba7s5-gnugrep-3.12/bin/grep -E
checking for bitstring.h... yes
checking for dirent.h... yes
checking for fcntl.h... yes
checking for inttypes.h... (cached) yes
checking for libproc.h... yes
checking for libutil.h... no
checking for ndir.h... no
checking for paths.h... yes
checking for pty.h... no
checking for stdint.h... (cached) yes
checking for sys/dir.h... yes
checking for sys/ndir.h... no
checking for sys/tree.h... no
checking for ucred.h... no
checking for util.h... yes
checking for library containing sys_signame... none required
checking for fmod in -lm... yes
checking for library containing flock... none required
checking for dirfd... yes
checking for flock... yes
checking for prctl... no
checking for proc_pidinfo... yes
checking for getpeerucred... no
checking for sysconf... yes
checking for asprintf... yes
checking for cfmakeraw... yes
checking for clock_gettime... yes
checking for closefrom... no
checking for explicit_bzero... no
checking for fgetln... yes
checking for freezero... no
checking for getdtablecount... no
checking for getdtablesize... yes
checking for getpeereid... yes
checking for getline... yes
checking for getprogname... yes
checking for htonll... no
checking for memmem... yes
checking for ntohll... no
checking for setenv... yes
checking for setproctitle... no
checking for strcasestr... yes
checking for strlcat... yes
checking for strlcpy... yes
checking for strndup... yes
checking for strsep... yes
checking for working strnlen... yes
checking for working strtonum... yes
checking for working reallocarray... no
checking for working recallocarray... no
checking for library containing clock_gettime... none required
checking for libevent_core >= 2... yes
checking for event2/event.h... yes
checking for bison... yes
checking for tinfow... yes
checking for tiparm... yes
checking for tiparm_s... yes
checking for libutf8proc... yes
checking for utf8proc.h... yes
checking for library containing utf8proc_charwidth... none required
checking for b64_ntop... no
checking for b64_ntop with -lresolv... yes
checking for library containing inet_ntoa... none required
checking for library containing socket... none required
checking for socket in -lxnet... no
checking if free doesn't work very well... no
checking for jemalloc... no
checking for CMSG_DATA... yes
checking for err... yes
checking for errx... yes
checking for warn... yes
checking for warnx... yes
checking for err.h... yes
checking for library containing imsg_add... no
checking for daemon... yes
checking for clang -std=gnu23 options to detect undeclared functions... none needed
checking for clang -std=gnu23 options to ignore future-version functions... -Werror=unguarded-availability-new
checking whether daemon is declared... yes
checking for stravis... yes
checking if strnvis is broken... yes
checking for library containing fdforkpty... no
checking for library containing forkpty... none required
checking for library containing kinfo_getfile... no
checking whether TAILQ_CONCAT is declared... yes
checking whether TAILQ_PREV is declared... yes
checking whether TAILQ_REPLACE is declared... no
checking for __progname... yes
checking for program_invocation_short_name... no
checking whether PR_SET_NAME is declared... no
checking whether SO_PEERCRED is declared... no
checking whether F_CLOSEM is declared... no
checking for /proc/$$... no
checking TERM... tmux-256color
checking platform... darwin
configure: 
configure: 	   macOS calloc(3) appears not to correctly
configure: 	   zero allocations in some circumstances;
configure: 	   to avoid this, configuring with
configure: 	   --enable-jemalloc is recommended. To build
configure: 	   without anyway, use --disable-jemalloc
configure: 
configure: error: must give --enable-jemalloc or --disable-jemalloc
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/n9vyi4yygxdfdmjimmfzqsg802m16s0a-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@ethancedwards8 @fpletz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556304
