From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyside6: wrong includedir in pc file
Date: Wed, 22 Oct 2025 13:07:13 +0000
Message-ID: <454545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454545
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

pyside6 update from 6.9.2 -> 6.10.0 introduced an error in its pkg-config file. The supposed include directory does not exist, breaking downstream pkgs (some private pkgs of mine, not sure if there's anything in nixpkgs).

I think it is an upstream bug (but haven't yet found how to report it upstream). They [changed](https://github.com/pyside/pyside-setup/commit/77c37b1937c9500a2af5a1bed2366058de74d1b7) the installation include directories but forgot to adjust the [pyside6.pc.in](https://github.com/pyside/pyside-setup/blob/v6.10.0/sources/pyside6/libpyside/pyside6.pc.in#L4). The pc file has "$out/include/PySide6" while it should be "$out/PySide6/include".

### Steps to reproduce
```console
$ nix-shell -p pkg-config

> ls $(pkg-config --variable=includedir $(nix build -f . --no-link --print-out-paths python3Packages.pyside6)/lib/pkgconfig/pyside6.pc)/pyside.h
ls: cannot access '/nix/store/6s9rgqjyizj095hwl841f3mm38ins3pq-pyside6-6.10.0/include/PySide6/pyside.h': No such file or directory

$ ls /nix/store/6s9rgqjyizj095hwl841f3mm38ins3pq-pyside6-6.10.0/PySide6/include/pyside.h
/nix/store/6s9rgqjyizj095hwl841f3mm38ins3pq-pyside6-6.10.0/PySide6/include/pyside.h
```
### Expected behaviour

Downstream pkgs with e.g. `#include <pyside.h>` should build if they use `pkg-config --cflags pyside6` flags

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

A simple patch fixes the issue for me, but needs to be upstreamed  (but I don't know how) or applied to nixpkgs:
```diff
diff --git a/sources/pyside6/libpyside/pyside6.pc.in b/sources/pyside6/libpyside/pyside6.pc.in
index eb45cb9a8..65822e6ec 100644
--- a/libpyside/pyside6.pc.in
+++ b/libpyside/pyside6.pc.in
@@ -1,7 +1,7 @@
 prefix=@CMAKE_INSTALL_PREFIX@
 exec_prefix=@CMAKE_INSTALL_PREFIX@
 libdir=@LIB_INSTALL_DIR@
-includedir=@CMAKE_INSTALL_PREFIX@/include/PySide6@pyside6_SUFFIX@
+includedir=@CMAKE_INSTALL_PREFIX@/PySide6@pyside6_SUFFIX@/include
 typesystemdir=@CMAKE_INSTALL_PREFIX@/share/PySide6@pyside6_SUFFIX@/typesystems
 gluedir=@CMAKE_INSTALL_PREFIX@/share/PySide6@pyside6_SUFFIX@/glue
 pythonpath=@PYTHON_SITE_PACKAGES@
```
### System metadata

nixpkgs 90b761fa7de589ca0165005f171a28cf407f6154.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454545
