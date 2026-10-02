From: "gregorywaynepower" <gregorywaynepower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: grass
Date: Fri, 02 Oct 2026 00:06:49 +0000
Message-ID: <569242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569242
X-GitHub-Login: gregorywaynepower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempt to build grass as a part of nixos-unstable. It appears to complain about not being able to find a proper version of PDAL >=1.7.1.

Edit: What's odd is that PDAL was last updated to 2.10.2 in https://github.com/NixOS/nixpkgs/commit/d632772ad87cd3391b6e0f83c039ba8129aded24 . Seems odd that this error is coming from this of all places.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347326927

### Relevant log output

```console
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/92dlgwcf1wsf6c7h74n4v1wrx210svpx-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
configure flags: --prefix=/nix/store/r53hmvhadklhg7gqn338cm58vk42p23b-grass-8.5.0 --with-blas --with-cairo-ldflags=-lfontconfig --with-cxx --with-fftw --with-freetype --with-geos --with-gdal --with-la>
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether to use C++... "yes"
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... -std=gnu++11
checking for executable suffix... no
checking for full floating-point support... yes
checking for pwd... /nix/store/2gfxiwls9hbgwdwcy43mprchwsq36mg6-coreutils-9.11/bin/pwd
checking for source directory... "/build/source"
checking for build directory... "/build/source"
checking for git... no
checking for GRASS headers commit date... 2026-10-01T23:58:34+00:00
checking for MacOSX App... "no"
checking for MacOSX architectures... no
checking for MacOSX SDK... no
checking how to build libraries... shared
checking for additional include dirs...
checking for additional library dirs...
checking for a BSD-compatible install... /nix/store/2gfxiwls9hbgwdwcy43mprchwsq36mg6-coreutils-9.11/bin/install -c
checking for flex... flex
checking for lex output file root... lex.yy
checking for lex library... none needed
checking whether yytext is a pointer... yes
checking for bison... bison -y
checking for ranlib... ranlib
checking for ar... ar
checking for env... env
checking for perl... no
checking for stdio.h... yes
...skipping...
checking for library containing cuserid... none required
checking for asprintf... yes
checking for strlcat... yes
checking for strlcpy... yes
checking for atan... no
checking for atan in -lm... yes
checking for dlsym... yes
checking for iconv... yes
checking for socket... yes
checking for location of zlib includes...
checking for zlib.h... yes
checking for location of zlib library...
checking for deflate in -lz... yes
checking whether to use bzlib... "no"
checking whether to use zstd... "yes"
checking for location of zstd includes...
checking for zstd.h... yes
checking for location of zstd library...
checking for ZSTD_compress in -lzstd... yes
checking for location of PROJ includes... /nix/store/ld7xrsm5whh8vn5367bn0ifvyimjcbif-proj-9.9.0-dev/include
checking for proj.h... yes
checking PROJ major version... 9
checking PROJ minor version... 9
checking PROJ patch version... 0
using PROJ version "9.9.0"
checking for location of PROJ library... /nix/store/mhprbax7n9iihcxpswwg12w9ld4dj9iv-proj-9.9.0/lib
checking for proj_pj_info in -lproj... yes
checking for location of PROJ data files... /nix/store/mhprbax7n9iihcxpswwg12w9ld4dj9iv-proj-9.9.0/share/proj
checking whether to use regex... "yes"
checking whether to use pcre... "no"
checking for location of regex includes...
checking for regex.h... yes
checking for location of regex library...
checking for regcomp... yes
checking whether to use Readline... "no"
checking whether to use PNG... yes
checking for libpng-config... /nix/store/yb5lz2i7rvlcxjz62764cvbw9fvfwkx2-libpng-apng-1.6.58-dev/bin/libpng-config
checking whether to use GDAL... yes
checking for gdal-config... /nix/store/6ng0bwz0rcfgn07144rfs6wmk1idrm5i-gdal-3.13.3/bin/gdal-config
checking GDAL major version version... 3
checking GDAL minor version version... 13
checking GDAL revision version version... 3
using GDAL version "3.13.3"
checking whether to use libLAS... no
checking whether to use PDAL... yes
configure: error: *** Unable to locate suitable (>=1.7.1) PDAL library.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260925.e94cb15`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/2s013d7g7sna6rls7nk0yy8343h6mdiw-source`

### Notify maintainers

@mpickering @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569242
