From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kakasi
Date: Tue, 15 Jul 2025 09:16:39 +0000
Message-ID: <425352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425352
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I updated and rebuilt to the latest version.
```
sudo nix flake update --flake ~/.config/nixos-config/
sudo nixos-rebuild switch --flake ~/.config/nixos-config/
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302580478

### Relevant log output

```console
nix log /nix/store/x1567zvih4ghn85wy55cvh9g9mxqx2bq-kakasi-2.3.6.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vab7j09rq3vc4sb7fm9gdjvaivvpskg3-kakasi-2.3.6.tar.xz
source root is kakasi-2.3.6
setting SOURCE_DATE_EPOCH to timestamp 1395125755 of file "kakasi-2.3.6/kakasi.spec"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/hap1dl47m85i9n3y5dnxckrh87ilbijm-kakasi-configure-c99.patch
patching file configure.in
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vab7j09rq3vc4sb7fm9gdjvaivvpskg3-kakasi-2.3.6.tar.xz
source root is kakasi-2.3.6
setting SOURCE_DATE_EPOCH to timestamp 1395125755 of file "kakasi-2.3.6/kakasi.spec"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/hap1dl47m85i9n3y5dnxckrh87ilbijm-kakasi-configure-c99.patch
patching file configure.in
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: Entering directory '.'
autoreconf: configure.in: not using Gettext
autoreconf: running: aclocal --force 
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
configure.in:84: warning: macro 'AM_ICONV' not found in library
autoreconf: configure.in: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: Consider adding 'AC_CONFIG_MACRO_DIRS([m4])' to configure.in,
libtoolize: and rerunning libtoolize and aclocal.
libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
autoreconf: configure.in: not using Intltool
autoreconf: configure.in: not using Gtkdoc
autoreconf: running: aclocal --force 
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
configure.in:84: warning: macro 'AM_ICONV' not found in library
autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
configure.in:7: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:9610: AM_INIT_AUTOMAKE is expanded from...
configure.in:7: the top level
configure.in:27: warning: The macro 'AC_PROG_LIBTOOL' is obsolete.
configure.in:27: You should run autoupdate.
aclocal.m4:122: AC_PROG_LIBTOOL is expanded from...
configure.in:27: the top level
configure.in:34: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.in:34: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.in:34: the top level
configure.in:102: warning: 'AM_CONFIG_HEADER': this macro is obsolete.
configure.in:102: You should use the 'AC_CONFIG_HEADERS' macro instead.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:9962: AM_CONFIG_HEADER is expanded from...
configure.in:102: the top level
configure.in:84: error: possibly undefined macro: AM_ICONV
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
```

### Additional context

```
error: 1 dependencies of derivation '/nix/store/rz88zcix9ryjg18wll0spvlhbhkjska7-quodlibet-full-4.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ipbgwfzvhyfr87x2yja4fgsg44d3z4j9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3vh6yla6q90lrfnjfpnl24s4nq2vk457-nixos-system-nixos-25.11.20250714.62e0f05.drv' failed to build
```
I think that means that quodlibet probaly is using the kakasi package. Since it has no maintainers, I'll also tag the `quodlibet-full` maintainers.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

quodlibet-full maintainers: @coroa @pbogdan
(kakasi has no maintainers)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/425352
