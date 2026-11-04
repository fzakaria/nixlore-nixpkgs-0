From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hypre: fix the cmake include directory
Date: Wed, 04 Nov 2026 05:29:33 +0000
Message-ID: <582997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582997
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake build for HYPRE currently installs headers to `$dev` but the CMake files lists the include directory as `$out`, which breaks downstream CMake consumers that try to link against HYPRE.
This is an issue in the upstream source which likely only surfaces in Nixpkgs due to our CMake patching.

This particular patch is needed to get [MFEM](https://github.com/mfem/mfem), which depends on HYPRE, building in Nixpkgs (MFEM will be a future PR).
MFEM, in turn, is a dependency of [palace](https://github.com/awslabs/palace), a 3D finite-element solver for electromagnetics, which I am working to add to Nixpkgs.

Concretely:

- HYPRE installs the headers to `${CMAKE_INSTALL_INCLUDEDIR}`
- HYPRE lists the include directory as `$<INSTALL_INTERFACE:include>`
- They agree as long as `${CMAKE_INSTALL_INCLUDEDIR}` is left at the default
- The Nixpkgs CMake hook sets `CMAKE_INSTALL_INCLUDEDIR=$dev/include` and `CMAKE_INSTALL_LIBDIR=$out/lib`
- Downstream linkers run into `Imported target "HYPRE::HYPRE" includes non-existent path "/nix/store/mvphh…-hypre-3.0.0/include"`
- This issue was not caught by the existing `passthru.tests` because CMake only reports a missing dependency at generation time.

While waiting for upstream to correct their CMake files, this PR patches them with the fix (replacing `$<INSTALL_INTERFACE:include>` with `$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>`).
It also adds a test (`passthru.tests.cmake-link`) which links against HYPRE that fails on the current code but passes after this patch.

`python3{13,14}Packages.firedrake` fail in `nixpkgs-review`, but they have the same failure on `master` (an undefined libspatialindex symbol in `supermeshimpl`).

The code in this PR was generated with assistance of Claude Code (Claude Opus 5.5).
I reviewed all code and wrote the commit messages and this text myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582997
base-commit: 8c9f35124f82b0cc3a96375d07857a631a007c9d
