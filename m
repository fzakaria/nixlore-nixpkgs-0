From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] suitesparse: 7.10.0 -> 7.14.1
Date: Fri, 30 Jan 2026 01:42:37 +0000
Message-ID: <485208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!IMPORTANT]
>
> This PR is a WIP. Do not merge.

Updates SuiteSparse to 7.14.1, the latest release, which allows building with newer versions of CUDA/GCC. Changelog: https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v7.14.1/ChangeLog

- Per the author of SuiteSparse, if building with METIS the version in-tree should be used: https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/9759b8c7538ecc92f9aa76b19fbf3f266432d113/CHOLMOD/SuiteSparse_metis/README.txt#L4-L7
- No more doc output
- Headers still install to `$dev/include/suitesparse` and are symlinked into `$dev/include`, as in Spack's recipe (https://github.com/spack/spack-packages/blob/9a7f32a93e4096ca0747ac19a10f77f9d2762786/repos/spack_repo/builtin/packages/suite_sparse/package.py#L324), so consumers such as petsc find them.

Commits:

1. **suitesparse: 7.10.0 -> 7.14.1.** With CUDA, the dev output now propagates what CHOLMOD's installed headers and CMake configuration need (see below).
2. **python3Packages.cvxopt: include SuiteSparse build dependencies.** cvxopt only passed SuiteSparse's paths through `CVXOPT_SUITESPARSE_*`, so the propagated CUDA headers never reached its build.
3. **python3Packages.nanoeigenpy: fix CUDA-enabled CHOLMOD builds.** It includes `cholmod.h` before Eigen 3.4 wraps it in `extern "C"`.
4. **eigen: backport CUDA-enabled CHOLMOD include fix** ([Eigen MR 1561](https://gitlab.com/libeigen/eigen/-/merge_requests/1561)). With CUDA, CHOLMOD's headers pull in CUDA headers with C++ declarations. Eigen 3.4's `CholmodSupport` includes `cholmod.h` inside `extern "C"`, which breaks them. CHOLMOD has its own linkage guards, so the fix removes Eigen's wrapper.

The eigen patch changes eigen's hash, so everything downstream of eigen rebuilds, including large Python packages (torch, jaxlib, onnxruntime) that don't use SuiteSparse.

## CUDA failures fixed

These fail on master's nixos-cuda jobsets and are fixed here:

- **`python3{13,14}Packages.cvxopt`**: `cholmod.h:474: fatal error: cublas_v2.h: No such file or directory` (https://hydra.nixos-cuda.org/build/1265271). With CUDA, the installed `cholmod.h` defines `CHOLMOD_HAS_CUDA` and includes `cublas_v2.h`, `cuda.h` and `cuda_runtime.h`, but master's `suitesparse.dev` propagates none of the CUDA libraries. suitesparse now sets `cudaPropagateToOutput = "dev"`, so the dev output propagates the CUDA libraries it was built with, and cvxopt lists `suitesparse` in `buildInputs` so it receives them.
- **`jrl-cmakemodules`**: ctest `21 - FindCHOLMOD` fails with ``Could not find `nvcc` executable in any searched paths`` from `CHOLMODConfig.cmake:67 (find_dependency)` (https://hydra.nixos-cuda.org/build/1264580). `CHOLMODConfig.cmake` and `SPQRConfig.cmake` call `find_dependency(CUDAToolkit)` when SuiteSparse is built with CUDA. suitesparse now propagates `cuda_nvcc` (and with it `setupCudaHook`), so CMake consumers find the toolkit. This failure was blocking pinocchio, eigenpy, nanoeigenpy, crocoddyl, aligator, coal, tsid, proxsuite, ndcurves, mim-solvers, example-robot-data, toppra and qgv; cvxopt's was blocking cvxpy, control, picos, qpsolvers, osqp, pepit, scikit-survival and sage.

## Testing

At 45ead6d79251 (the same changes rebased on master adff9cd5b5af), on x86_64-linux through remote builders. The PR now targets staging (rebased on 4b31fbdfcba2 as e739a0ef35c2); there the packages below were only re-evaluated, not rebuilt:

| Package | No CUDA | CUDA (`cudaCapabilities = [ "8.9" ]`) |
|---|---|---|
| suitesparse | builds | builds; `dev` propagates cuBLAS, cudart, CRT, NVRTC and CCCL, plus `cuda_nvcc` as a native input |
| python314Packages.cvxopt | builds, checks pass | builds, 40 tests OK (6 skipped) |
| python313Packages.cvxopt | | builds, 40 tests OK (6 skipped) |
| jrl-cmakemodules | | builds, 307/307 tests pass, including `FindCHOLMOD` |
| python3Packages.eigenpy | | builds, 72/72 tests pass |
| python3Packages.nanoeigenpy | | builds, 30/30 tests pass |
| petsc | | builds; configure finds SuiteSparse 7.14.1 (`spqr umfpack klu cholmod amd`), and `ex19` runs with SuiteSparse in the install check. PETSc warns that it is tested with 7.12. |

Eval of these packages and their main dependents (eigen, pinocchio, petsc4py, cvxpy, sage) succeeds on x86_64-linux and aarch64-linux, with and without `cudaSupport`, and on aarch64-darwin (also with `enableAccelerate = true`). `nix-build ci -A fmt.check` and nixpkgs-vet pass.

Earlier results at 8dedf69d70a2, on x86_64-linux without CUDA and with CUDA (`cudaCapabilities = [ "8.9" ]`):

| Package | Result |
|---|---|
| minc_widgets, naev, python3Packages.opensfm (no CUDA) | build |
| g2o, gama, naev, openmvg, xfitter, petsc, python3Packages.petsc4py, python3Packages.opensfm (CUDA) | build. petsc finds the SuiteSparse headers. |
| python313Packages.bambi | builds (238 passed). It no longer depends on SuiteSparse and is only rebuilt because of eigen. |
| sage | same failure as on master, unrelated to this PR, only on builders that mount the store read-only: https://github.com/NixOS/nixpkgs/pull/577424 |
| openmvs (CUDA) | fails on master too, because openmvs has no CUDA support: https://github.com/NixOS/nixpkgs/pull/577422 |

python3Packages.typer's `test_file_error` also fails on master on builders with 11 or more cores. It blocked naev, opensfm and sage here: https://github.com/NixOS/nixpkgs/pull/577207.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485208
base-commit: 2f07762e40763a5af11cf06a1bb9c2ff1cba921d
