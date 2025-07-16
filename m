From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caribou: autoreconf error
Date: Wed, 16 Jul 2025 20:58:35 +0000
Message-ID: <425914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425914
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Building caribou on NixOS unstable is failing in the configuration phase.

### Steps to reproduce

$ nix-build --option sandbox true -K -A caribou

### Expected behaviour

Successfull build.

### Screenshots

_No response_

### Relevant log output

```console
$ nix-build --option sandbox true -K -A caribou
this derivation will be built:
  /nix/store/b8lzwqz4pvmf8sy9n9hckznjbr7ikvk5-caribou-0.4.21.drv
building '/nix/store/b8lzwqz4pvmf8sy9n9hckznjbr7ikvk5-caribou-0.4.21.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/1j0dxk23bq9mg0p1h740ga082p95g83h-caribou-0.4.21.tar.xz
source root is caribou-0.4.21
setting SOURCE_DATE_EPOCH to timestamp 1468991711 of file "caribou-0.4.21/modules/gtk2/caribou-gtk-module.h"
Running phase: patchPhase
applying patch /nix/store/svxng3wwmz21b533389738x6pizsf9p8-attachment.cgi?id=364774
patching file data/antler/style.css
patch unexpectedly ends in middle of line
applying patch /nix/store/wq4rx8cjb6fln7vh6y7n6qrcy3fh6p2n-c52ce71c49dc8d6109a58d16cc8d491d7bd1d781.patch
patching file libcaribou/Makefile.am
patching file tools/Makefile.am
patching file tools/fix_gir.py
applying patch /nix/store/5p9zcmggdkw8y5a8s65hcvxwbgilhjrw-fix-build-modern-vala.patch
patching file libcaribou/key-model.vala
applying patch /nix/store/9z732d5ym1kl7b17hg6y34y72yvql2b2-CVE-2021-3567.patch
patching file libcaribou/xadapter.vala
patching script interpreter paths in .
./tools/make_schema.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/pdhf588mnxwf0yz6lg42jrvv0i7nx8i2-python3-3.13.5-env/bin/python"
./tools/convert_cldr.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/pdhf588mnxwf0yz6lg42jrvv0i7nx8i2-python3-3.13.5-env/bin/python"
./bin/caribou-preferences.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./bin/antler-keyboard.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./compile: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./py-compile: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./missing: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./depcomp: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
substituteStream() in derivation caribou-0.4.21: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'libcaribou/Makefile.am')
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4 ${ACLOCAL_FLAGS}
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: running: intltoolize --copy --force
You should update your 'aclocal.m4' by running aclocal.
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4 ${ACLOCAL_FLAGS}
autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
configure.ac:9: warning: The macro 'AM_PROG_LIBTOOL' is obsolete.
configure.ac:9: You should run autoupdate.
m4/libtool.m4:101: AM_PROG_LIBTOOL is expanded from...
configure.ac:9: the top level
configure.ac:84: warning: The macro 'GLIB_GNU_GETTEXT' is obsolete.
configure.ac:84: You should run autoupdate.
aclocal.m4:604: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:704: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:84: the top level
configure.ac:84: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:84: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
aclocal.m4:289: GLIB_LC_MESSAGES is expanded from...
aclocal.m4:604: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:704: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:84: the top level
configure.ac:84: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:84: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
aclocal.m4:388: GLIB_WITH_NLS is expanded from...
aclocal.m4:604: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:704: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:84: the top level
configure.ac:84: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:84: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
aclocal.m4:388: GLIB_WITH_NLS is expanded from...
aclocal.m4:604: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:704: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:84: the top level
configure.ac:84: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
configure.ac:84: You should run autoupdate.
./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
aclocal.m4:388: GLIB_WITH_NLS is expanded from...
aclocal.m4:604: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:704: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:84: the top level
configure.ac:127: warning: AM_NLS is m4_require'd but not m4_defun'd
m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
configure.ac:127: the top level
configure.ac:152: warning: AC_OUTPUT should be used without arguments.
configure.ac:152: You should run autoupdate.
configure:16537: error: possibly undefined macro: AM_NLS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
note: keeping build directory '/tmp/nix-build-caribou-0.4.21.drv-0/build'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.git.237c0ccc6584`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425914
