From: "macalimlim" <macalimlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: alttab
Date: Fri, 09 Jan 2026 07:19:29 +0000
Message-ID: <478315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478315
X-GitHub-Login: macalimlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Include alttab in systemPackages
```nix
environment.systemPackages = with pkgs; [
  alttab
];
```2. Update then switch
```bash
$ nix-channel --update ; nixos-rebuild switch
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317822937

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/1jl5yllvy1hwh9sphwa704v77m8jlvx9-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/i6vhgvkyljmgncgwff2jl1f0qyw2gjjb-autoconf-2.72/bin/autoconf
autoreconf: running: /nix/store/i6vhgvkyljmgncgwff2jl1f0qyw2gjjb-autoconf-2.72/bin/autoheader
autoreconf: running: automake --add-missing --copy --no-force
autoreconf: Leaving directory '.'
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/zbqgkbwvf70swkh7d7by3fzh72xn9lqz-alttab-1.7.1
checking for a BSD-compatible install... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of gcc... none
checking pkg-config is at least version 0.9.0... yes
checking for x11... yes
checking for xft... yes
checking for xrender... yes
checking for xrandr... yes
checking for libpng... yes
checking for xpm... yes
checking for standalone fts library... no
configure: libfts or musl-fts not found. Assuming that fts functions are included in libc.
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for uthash.h... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating doc/Makefile
config.status: creating test/Makefile
config.status: creating config.h
config.status: executing depfiles commands
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in src
make[2]: Entering directory '/build/source/src'
gcc -DHAVE_CONFIG_H -I. -I..    -I/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/21wibc25j73yapw3si0qbq1cyrv1dyfw-libxft-2.3.9-dev/include -I/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/b4vxwmm7dr91x6ihh052k8ksxx5lybmj-libxrender-0.9.12-dev/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/gxjanaww2n1bvjliffvxlmik6lic3zbi-libxrandr-1.5.4-dev/include -I/nix/store/li0sf0lhm30c83s1vi6filranamk9q3c-libpng-apng-1.6.52-dev/include/libpng16  -I/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/lvb2mbivq18sj4a28nkiq5qjvvq5km8j-libxpm-3.5.17-dev/include -Wall -g -O2 -c -o alttab.o alttab.c
gcc -DHAVE_CONFIG_H -I. -I..    -I/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/21wibc25j73yapw3si0qbq1cyrv1dyfw-libxft-2.3.9-dev/include -I/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/b4vxwmm7dr91x6ihh052k8ksxx5lybmj-libxrender-0.9.12-dev/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/gxjanaww2n1bvjliffvxlmik6lic3zbi-libxrandr-1.5.4-dev/include -I/nix/store/li0sf0lhm30c83s1vi6filranamk9q3c-libpng-apng-1.6.52-dev/include/libpng16  -I/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/include -I/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/include -I/nix/store/lvb2mbivq18sj4a28nkiq5qjvvq5km8j-libxpm-3.5.17-dev/include -Wall -g -O2 -c -o gui.o gui.c
alttab.c: In function 'grabKeysAtStartup':
alttab.c:536:25: error: too many arguments to function 'getOffendingModifiersMask'; expected 0, have 1
  536 |     g.ignored_modmask = getOffendingModifiersMask(dpy); // or 0 for g.debug
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~ ~~~
In file included from alttab.c:31:
util.h:69:14: note: declared here
   69 | unsigned int getOffendingModifiersMask();
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:387: alttab.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:374: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:315: all] Error 2
```
### Additional context

output of `nixos-rebuild switch`

https://github.com/user-attachments/assets/e861df88-b0e8-4cf1-b063-20ea1e1c912a

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62-xanmod1, NixOS, 26.05 (Yarara), 26.05pre917670.c0b0e0fddf73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/d01d36216haxp8i1j92x7ll2z8qvim30-nixos/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478315
