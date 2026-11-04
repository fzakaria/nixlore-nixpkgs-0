From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] palace: init at 0.20.0
Date: Wed, 04 Nov 2026 06:11:59 +0000
Message-ID: <583012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583012
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [palace](https://github.com/awslabs/palace) v0.20.0, a 3D finite-element solver for electromagnetics. A number of palace's dependencies were not in Nixpkgs, so this PR adds them:

- [scnlib](https://github.com/eliaskosunen/scnlib) v4.0.1, an implementation of scanf for modern C++
- [gslib](https://github.com/Nek5000/gslib) v1.0.9, a C library for sparse communications (gather/scatter)
- [libCEED](https://github.com/CEED/libCEED) v1.0.1, a library for efficient element-based discretization, useful in finite element solvers
- [MFEM](https://github.com/mfem/mfem) v4.10, a lightweight, general, scalable C++ library for finite element methods

This PR depends on a number of other PRs:

- [ ] [SuperLU_DIST v9.2.0 -> v9.3.1](https://github.com/NixOS/nixpkgs/pull/595936)
- [ ] [HYPRE patch](https://github.com/NixOS/nixpkgs/pull/582997)
- [x] [ParMETIS patch for Darwin](https://github.com/NixOS/nixpkgs/pull/582998)

With the above patches and packages, `palace` builds and the example files match the regression test references within tolerances on both aarch64-darwin and x86_64-linux.

Not all backends or solvers are currently enabled. SUNDIALS, libxsmm, MUMPS/STRUMPACK, ARPACK, OpenMP, and GPU backends are not enabled yet.

The code in this PR was generated with assistance of Claude Opus 5.5. I reviewed all code and wrote the commit messages and this text myself.

## Nontrivial packaging information

### scnlib

The build backports a [fix](https://github.com/eliaskosunen/scnlib/commit/144a590f6c7861101579069e89dfb1db0ddfec25) from `scnlib` so that it works against `fast-float >= 7` (scnlib has not had a release since 2024). The internal tests are run in `checkPhase` (and they passed for me on aarch64-darwin and x86_64-linux).

### libCEED

The build overrides `OPT` to remove `-march=native` and `-mcpu=native` so that our build is a bit more portable. We also build in install mode and run the test suite on the four CPU backends after installation. With a normal `checkPhase` setup, the library gets built twice with minor differences in the JIT source root.

The CUDA, HIP, MAGMA, and libxsmm backends are not enabled in this initial PR.

### MFEM

The build defaults to parallel with MPI, HYPRE, METIS, LAPACK, and zlib. When MPI is enabled, we build with SuperLU and gslib. `withParmetis` defaults to false because ParMETIS is unfree.

To test the build, we compile and run an example (serially and in parallel if we have MPI). This copies some mesh data in to the build directory which we then remove.

### Palace

This build replaces a CMake downloading superbuild with a direct build (following the example of how Spack does). There are a few private package builds:

- `mfem-palace`, which includes patches carried by upstream palace
- `superlu_dist` with upstream patches for performance and bugfixes
- a complex-scalar version of PETSc
- SLEPc without ARPACK

As each palace version includes patches on top of MFEM/SuperLU_DIST which change with each release, we opt palace out of auto updates.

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

`python3{13,14}Packages.firedrake` fail in `nixpkgs-review`, but they have the same failure on `master` (an undefined `libspatialindex` symbol in `supermeshimpl`).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/583012
base-commit: ae65078cd1e8970155ab81728c309ead3e9e088a
