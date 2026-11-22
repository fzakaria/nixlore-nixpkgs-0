From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: freebsd.libbsdxml
Date: Sun, 22 Nov 2026 15:52:46 +0000
Message-ID: <591771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591771
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

add the package to system packages

hydra web ui doesnt respond

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yhsb2p2p8h9l86b9pgdy8jf6qjcfljrr-libexpat-filtered-src
source root is libexpat-filtered-src
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
FreeBSD makeFlags: DEBUGFILEDIR=/nix/store/k31vxdr89w7ph83gjlz15rywzgrc5fd6-libexpat-15.0.0/lib/debug\ MANDIR=/nix/store/k31vxdr89w7ph83gjlz15rywzgrc5fd6-libexpat-15.0.0/share/man/man\ CO>
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/8favl12dxjfxwzgqq5jh53k2kjn19nn9-bash-5.3p9/bin/bash DEBUGFILEDIR=/nix/store/k31vxdr89w7ph83gjlz15rywzgrc5fd6-libexpat-15.0.0/lib/debug MANDIR=/nix/store/k31>
sh: /build/libexpat-filtered-src/sys/conf/newvers.sh: No such file or directory
--- xmlparse.o ---
--- xmlrole.o ---
--- xmltok.o ---
--- libbsdxml.3.gz ---
--- bsdxml.h ---
--- bsdxml_external.h ---
--- xmlparse.o ---
gcc  -O2 -pipe -fno-common -I/build/libexpat-filtered-src/lib/libexpat -DHAVE_EXPAT_CONFIG_H   -ffile-prefix-map=/build/libexpat-filtered-src=/src -ffile-prefix-map=/build/libexpat-filter>
gcc  -O2 -pipe -fno-common -I/build/libexpat-filtered-src/lib/libexpat -DHAVE_EXPAT_CONFIG_H   -ffile-prefix-map=/build/libexpat-filtered-src=/src -ffile-prefix-map=/build/libexpat-filter>
gcc  -O2 -pipe -fno-common -I/build/libexpat-filtered-src/lib/libexpat -DHAVE_EXPAT_CONFIG_H   -ffile-prefix-map=/build/libexpat-filtered-src=/src -ffile-prefix-map=/build/libexpat-filter>
gzip -cn libbsdxml.3 > libbsdxml.3.gz
--- bsdxml.h ---
sed -e 's/XmlParse_INCLUDED/_BSD_XML_H_/'  -e 's/COPYING/src\/contrib\/expat\/COPYING/'  -e 's/expat_external/bsdxml_external/' /build/libexpat-filtered-src/contrib/expat/lib/expat.h  > b>
--- xmlparse.o ---
rror=format-truncation -Wno-error=implicit-fallthrough -Wno-error=int-in-bool-context -Wno-error=memset-elt-size -Wno-error=noexcept-type -Wno-error=nonnull -Wno-error=pointer-compare -Wn>
--- xmlrole.o ---
or=format-truncation -Wno-error=implicit-fallthrough -Wno-error=int-in-bool-context -Wno-error=memset-elt-size -Wno-error=noexcept-type -Wno-error=nonnull -Wno-error=pointer-compare -Wno->
--- xmltok.o ---
=format-truncation -Wno-error=implicit-fallthrough -Wno-error=int-in-bool-context -Wno-error=memset-elt-size -Wno-error=noexcept-type -Wno-error=nonnull -Wno-error=pointer-compare -Wno-er>
--- bsdxml_external.h ---
cp -f /build/libexpat-filtered-src/contrib/expat/lib/expat_external.h bsdxml_external.h
--- xmlrole.o ---
In file included from /build/libexpat-filtered-src/contrib/expat/lib/xmlrole.c:41:
/build/libexpat-filtered-src/lib/libexpat/expat_config.h:7:10: fatal error: machine/endian.h: No such file or directory
    7 | #include <machine/endian.h>
      |          ^~~~~~~~~~~~~~~~~~
compilation terminated.
--- xmltok.o ---
In file included from /build/libexpat-filtered-src/contrib/expat/lib/xmltok.c:49:
/build/libexpat-filtered-src/lib/libexpat/expat_config.h:7:10: fatal error: machine/endian.h: No such file or directory
    7 | #include <machine/endian.h>
      |          ^~~~~~~~~~~~~~~~~~
compilation terminated.
--- xmlrole.o ---
*** [xmlrole.o] Error code 1

make: stopped making "all" in /build/libexpat-filtered-src/lib/libexpat
--- xmltok.o ---
*** [xmltok.o] Error code 1

make: stopped making "all" in /build/libexpat-filtered-src/lib/libexpat
--- xmlparse.o ---
In file included from /build/libexpat-filtered-src/contrib/expat/lib/xmlparse.c:69:
/build/libexpat-filtered-src/lib/libexpat/expat_config.h:7:10: fatal error: machine/endian.h: No such file or directory
    7 | #include <machine/endian.h>
      |          ^~~~~~~~~~~~~~~~~~
compilation terminated.
*** [xmlparse.o] Error code 1

make: stopped making "all" in /build/libexpat-filtered-src/lib/libexpat
make: 3 errors

make: stopped making "all" in /build/libexpat-filtered-src/lib/libexpat
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.05 (Yarara), 26.05.20261121.94c3211`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0j3mwnl5n7xfl45ar8nn4z08iq5l34qq-source`

### Notify maintainers

@rhelmot @artemist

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
GitHub: https://github.com/NixOS/nixpkgs/issues/591771
