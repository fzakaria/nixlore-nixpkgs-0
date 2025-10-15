From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: audit-i686-unknown-linux-gnu-4.1.2-unstable
Date: Wed, 15 Oct 2025 07:11:20 +0000
Message-ID: <452179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452179
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Add nvidia drivers
- Run nixos-rebuild after update flake inputs

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/6wxc2d9rrb3narr8vv0zqhx6dy48m6gg-audit-i686-unknown-linux-gnu-4.1.2-unstable-2025-09-06.drv' failed with exit code 2;
       last 25 log lines:
       > make[3]: Nothing to be done for 'all-am'.
       > make[3]: Leaving directory '/build/source/tools'
       > make[2]: Leaving directory '/build/source/tools'
       > Making all in bindings
       > make[2]: Entering directory '/build/source/bindings'
       > Making all in python
       > make[3]: Entering directory '/build/source/bindings/python'
       > Making all in python3
       > make[4]: Entering directory '/build/source/bindings/python/python3'
       > /nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash ../../../libtool  --tag=CC   --mode=compile i686-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I../../..  -I../../../auparse -I../../.. -I/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/include/python3.13 -I/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/include/python3.13  -shared -g -O2 -c -o ../../../bindings/python/auparse_la-auparse_python.lo `test -f '../../../bindings/python/auparse_python.c' || echo './'`../../../bindings/python/auparse_python.c
       > libtool: compile:  i686-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I../../.. -I../../../auparse -I../../.. -I/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/include/python3.13 -I/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/include/python3.13 -g -O2 -c ../../../bindings/python/auparse_python.c  -fPIC -DPIC -o ../../../bindings/python/.libs/auparse_la-auparse_python.o
       > In file included from /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/include/python3.13/Python.h:64,
       >                  from ../../../bindings/python/auparse_python.c:2:
       > /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/include/python3.13/pyport.h:399:2: error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
       >   399 | #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
       >       |  ^~~~~
       > make[4]: *** [Makefile:522: ../../../bindings/python/auparse_la-auparse_python.lo] Error 1
       > make[4]: Leaving directory '/build/source/bindings/python/python3'
       > make[3]: *** [Makefile:394: all-recursive] Error 1
       > make[3]: Leaving directory '/build/source/bindings/python'
       > make[2]: *** [Makefile:415: all-recursive] Error 1
       > make[2]: Leaving directory '/build/source/bindings'
       > make[1]: *** [Makefile:478: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:410: all] Error 2
       For full logs, run:
         nix log /nix/store/6wxc2d9rrb3narr8vv0zqhx6dy48m6gg-audit-i686-unknown-linux-gnu-4.1.2-unstable-2025-09-06.drv
error: 1 dependencies of derivation '/nix/store/00wpc3d9f8ic7fnb7ckj80g6havnal7k-dbus-i686-unknown-linux-gnu-1.14.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gbhqyxzq09dh85ndn1jjyfa2c7mbpvd8-etc.drv' failed to build
copying path '/nix/store/kq6vsj393zpkfynh6k6s92jjryy715aw-python3.13-pyudev-0.24.3' from 'https://cache.nixos.org'
copying path '/nix/store/87m0bfli6f63fx1shw4sw59cjcqpvzb0-zstd-1.5.7-dev' from 'https://cache.nixos.org'
copying path '/nix/store/95avdphsggpbbzmsx0il6il4jdwkkjfn-spandsp-0.0.6' from 'https://cache.nixos.org'
copying path '/nix/store/npvdibysx06i972m3f527r03zjx3g26j-tpm2-tss-4.1.3' from 'https://cache.nixos.org'
copying path '/nix/store/gbwp83jg6nhx8p2l81q5jgsby8s2m30f-systemd-minimal-257.9' from 'https://cache.nixos.org'
copying path '/nix/store/fm17as3vjcak1d8cqrz56ajq3pmfds59-systemd-minimal-257.9' from 'https://cache.nixos.org'
copying path '/nix/store/ar607v1rlhs1j1fvzawd7dihymbz6z61-raptor2-2.0.16' from 'https://cache.nixos.org'
copying path '/nix/store/6yaw67520hgwm8vmviy6vnd4d7h8ymk8-wildmidi-0.4.6' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/1q5wpvm80nqq8dq44ip9lvx1f675yla0-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lls9z2za051g1ysp7g8lna4m9i8ixc4a-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fs5lsc90k13jirgnlv69sigwrj40lzyk-nixos-system-skadi-25.11.20251012.cf3f5c4.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@LordGrimmauld 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452179
