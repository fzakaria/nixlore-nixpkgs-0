From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python314: build with JIT support
Date: Sat, 27 Sep 2025 19:32:46 +0000
Message-ID: <446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446749
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 now builds with JIT support that can be enabled via `PYTHON_JIT=1` environment variable. While supported since 3.13, I kept it disabled to avoid massive rebuilds.
```
/nix/store/zjsq011f54lqla4fl3880chz072yv535-python3-3.14.0rc3/bin/python
Python 3.14.0rc3 (main, Sep 18 2025, 08:45:38) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import sys; print(sys._jit.is_available(), sys._jit.is_enabled())
True False
>>>
```
``` 
PYTHON_JIT=1 /nix/store/zjsq011f54lqla4fl3880chz072yv535-python3-3.14.0rc3/bin/python
Python 3.14.0rc3 (main, Sep 18 2025, 08:45:38) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import sys; print(sys._jit.is_available(), sys._jit.is_enabled())
True True
>>>
```
https://docs.python.org/3.14/whatsnew/3.14.html#binary-releases-for-the-experimental-just-in-time-compiler

> Downstream source builds and redistributors can use the [--enable-experimental-jit=yes-off](https://docs.python.org/3.14/using/configure.html#cmdoption-enable-experimental-jit) configuration option for similar behavior.

JIT does not currently support free-threaded builds so it's disabled there by default.

LLVM 19 is required as per https://github.com/python/cpython/blob/main/Tools/jit/README.md.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446749
base-commit: 135013a6c475770c2065a341a0efe7eaa0cf0256
