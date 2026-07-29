From: "gs8njzxb2h-tech" <gs8njzxb2h-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeBSD 15.1 port: gnulib `posix_spawn_file_actions_addchdir` conflict and bootstrap libc++ incompatibility
Date: Wed, 29 Jul 2026 12:55:34 +0000
Message-ID: <547080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547080
X-GitHub-Login: gs8njzxb2h-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Building any package on FreeBSD 15.1 (Nix 2.32.4, nixpkgs unstable) hits two issues:

1. gnulib `posix_spawn_file_actions_addchdir` conflicting declaration — FreeBSD 15.1 declares this function in `<spawn.h>` but gnulib's configure fails to detect it, causing a `conflicting types` error. Affects `gnum4`, `gettext`, `bison` and any package using gnulib's execute module.

2. Bootstrap libc++ headers incompatible with FreeBSD 15.1 — `/nix/store/*-bootstrapLibs/include/c++/v1/` conflicts with `/usr/include/c++/v1/` giving errors like `unknown type name '_LIBCPP_NODISCARD'`, `use of undeclared identifier 'FP_NAN'`, and `wint_t` conflicts. Affects all C++ packages (nghttp2, cmake, etc.).

### Steps to reproduce

In a FreeBSD 15.1 jail with Nix:
  nix-shell -p hello --run hello

### Expected behaviour

Packages should build without gnulib header conflicts and without C++ standard library header conflicts.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

- freebsd-version: 15.1-RELEASE-p1
- nix --version: nix (Nix) 2.32.4
- uname -a: FreeBSD nix-test 15.1-RELEASE FreeBSD 15.1-RELEASE releng/15.1-n283562-96841ea08dcf GENERIC amd64

For issue #1, per-package workaround: add `ac_cv_func_posix_spawn_file_actions_addchdir=yes` to configureFlags.

### System metadata

- freebsd-version: 15.1-RELEASE-p1
- nix --version: nix (Nix) 2.32.4
- uname -a: FreeBSD nix-test 15.1-RELEASE releng/15.1-n283562-96841ea08dcf GENERIC amd64

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547080
