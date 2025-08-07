From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pypy: make CFFI builds find libsqlite3
Date: Thu, 07 Aug 2025 10:00:42 +0000
Message-ID: <431707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431707
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the PyPy build, which has been [broken since June 2025](https://hydra.nixos.org/build/300429922). The issue was tracked down in #419942:
Basically, SQLite stopped setting `SONAME` for `libsqlite3.so` since their switch to `autosetup` (in v3.50).
This breaks `ctypes.util.find_library()` for CPython 2.7 (and PyPy 2.7) only.
However, both PyPy 2.7 and PyPy 3.x are built using PyPy 2.7, and since this is a build-time issue, it also affects PyPy 3.

This is one approach to fix this. Others would include:
- back-porting the fix from Python3 to `pypy27_prebuilt` and `pypy27`, similar to what is done for CPython 2 (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/cpython/2.7/find_library-gcc10.patch),
- ~abandoning PyPy 2.7 fully and buildling PyPy 3.X using CPython 2.7 (but this [apparently can take 2-3 times longer](https://doc.pypy.org/en/latest/build.html))~ (not an option as CPython 2.7 is unsupported, insecure, and due for removal in Nixpkgs soon), or
- setting the `SONAME` again for `libsqlite3`, using `--soname=legacy` configure flag for SQLite (as suggested in #419942).
We could also disable the `sqlite3` module, but that seems like the worst idea.

I noticed that there are also some other patches to the CPython 2.7 standard library which should probably also be applied to PyPy 2.7 (since PyPy's standard library is mostly copied verbatim from CPython). In the end, it boils down to whether PyPy 2.7 should be supported
1. not at all (building PyPy 3.x using CPython);
2. well enough to just build PyPy 3; or
3. fully (in which case there are a number of patches that should probably be applied);

I have tested this locally using a follow-up to #430846, which uses the (now working) PyPy 3.11 in the `icestorm` package.

Resolves #419942.

---

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/431707
base-commit: b14a5f5b45eefad36f336894580bc4bccc602484
