From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pagmo2: split dev output
Date: Thu, 01 Oct 2026 20:27:31 +0000
Message-ID: <569163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569163
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splits a `dev` output out of `pagmo2` (headers, the CMake package and `nix-support`), so the
eigen, nlopt, `ipopt-dev` and `boost-dev` that pagmo propagates for its headers stop landing in
the runtime closure of everything that links it. Through `openturns` that is every vtk consumer.

Motivation: part of the same series as #568868 (vtk) and #568869 (pcl), for a runtime-only version of
[nix-ros-overlay][ros]'s jazzy `desktop_full`. With those applied, `vtk → openturns → pagmo2 →
boost-dev` was the largest `-dev` path left in rtabmap's closure (151 MiB).

[ros]: https://github.com/lopsided98/nix-ros-overlay

## Things done

1. `pagmo2` (with its own tests, `doCheck = true`) and `pagmo2.passthru.tests.cmake-config`
   build and pass; `out` contains only `lib/` and references no `-dev` path, and an ldd sweep
   of `out` finds nothing missing.
2. openturns and `python3Packages.pygmo` build. dartsim fails on master with GCC 16
   (`-Werror=deprecated` in `dart/optimizer/Function.cpp`, unrelated to pagmo); built with
   `-Wno-error` it configures and builds against the split, including
   `libdart-optimizer-pagmo`, and its ldd sweep is clean.
3. vtk built together with #568868: vtk and `vtk.passthru.tests.cmake-config` build and pass,
   `out` references no `-dev` path and the ldd sweep is clean (200 ELF files).
4. 96 rebuilds on x86_64-linux and 54 on aarch64-darwin (mostly vtk's reverse dependencies via
   openturns), hence master.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Assisted-by: Claude Code (Claude Opus 5.5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569163
base-commit: d99c1ddaee820be3bd5649b2d29b77baa7307a37
