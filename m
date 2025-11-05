From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 05 Nov 2025 10:54:16 +0000
Message-ID: <458786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    or-tools: 9.12 -> 9.14

    Some of the patches we ship(ed) had to be regenerated.

    or-tools now uses abseil-cpp_202505, and we need to ensure everything
    uses that, to avoid another version of abseil leaking into the build.

    pybind11 needs to be downgraded to 2.13.6 (I vendored the old nixpkgs
    expression for that).
    pybind11 also needs to be patched to fix math_opt's elemental python
    binding.
    or-tools ships this in their repo as a patch to their pybind11_bazel
    dep, including a patch file there. I decided to pop one layer of
    patching, and vendor the patch in here.

    Upstream also patches their scipopts-scip dependency, renaming some
    CMake targets, so we need to patch our dependency as well (and restore
    find_package() discovery that broke).

---

    or-tools: move pybind11-protobuf package into or-tools

    or-tools is the only consumer of this library, and
    1910563bb3c0a76aae035d578a8c094c5646baa7 is already one instance of the
    toplevel build being broken.

    Absorb pybind11-protobuf into or-tools, and manage the pinning there. It
    will also make it much easier to do the upcoming or-tools bump, which
    will also change these version bounds.

    pybind11-protobuf is not actually packaged in the version that or-tools
    asks for, but trying to use that version showed it wants abseil from
    2023, which has been removed from nixpkgs.

---

    Revert "abseil-cpp_202505: drop"

    This reverts commit 7559006efc5254e8e096084fd8dd349306430acd.

    It is needed for the current or-tools release, 9.14:

    https://github.com/google/or-tools/blob/93dafb79a0261b5211f4eb17437aeebd7f45e543/MODULE.bazel#L16

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/458786
base-commit: f62d8dbdef6df8ecf85f29b21bfb5e0ba017428c
