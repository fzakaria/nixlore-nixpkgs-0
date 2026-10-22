From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openmvs: support CUDA
Date: Thu, 22 Oct 2026 15:17:54 +0000
Message-ID: <577422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577422
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openmvs doesn't build with `cudaSupport = true`. On master, configuring fails because OpenCV's exported CMake config requires the CUDA toolkit ("Could not find nvcc"). Where a dependency propagates nvcc instead (for example ceres-solver with a CUDA-enabled SuiteSparse, as in #485208), openMVS automatically enables its own CUDA backend and then fails on the missing `CUDA::curand` target.

Two commits:

1. **openmvs: fix crash when logging CUDA errors without a GPU.** `__reportCudaError` logs the strings from `cuGetErrorName`/`cuGetErrorString` without checking whether those calls succeeded. When they fail, they leave their out-parameters untouched, as they do with the CUDA driver stub (`CUDA_ERROR_STUB_LIBRARY`). openMVS then prints uninitialized pointers and segfaults in `initDevice` before it can fall back to the CPU. Under gdb in the build sandbox: `__strlen_evex` ← `__vsnprintf_internal` ← `SEACAVE::Log::Write` ← `SEACAVE::CUDA::initDevice` ← `MVS::Mesh::InitKernels` ← `PipelineTest`. The patch initializes both strings. Upstream `develop` still has the bug; I've submitted it upstream as cdcseacave/openMVS#1316.
2. **openmvs: support CUDA.**
   - When `cudaSupport` is on, build openMVS's own CUDA backend: set `OpenMVS_USE_CUDA` from `cudaSupport`, add `cuda_nvcc`, `cuda_cudart` and `libcurand`, and use `backendStdenv`. Setting `OpenMVS_USE_CUDA` explicitly means the backend no longer turns on just because nvcc happens to be present.
   - Set `CMAKE_CUDA_ARCHITECTURES` from `cudaPackages.flags`. Upstream's default is `native`, which needs a GPU at build time.
   - Drop the hardcoded `CUDA_ARCHITECTURES "50;72;75"` for pyOpenMVS, which CUDA 13 rejects (`compute_50`). Upstream removed it after v2.4.0 in cdcseacave/openMVS@b2f21a032376. That's a squash of 23 files, and its hunk for this file doesn't apply to v2.4.0, so the line is removed with `substituteInPlace` instead.

With commit 1, `PipelineTest` passes in the CUDA build without a GPU, taking the CPU path.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Built on x86_64-linux with `cudaCapabilities = [ "8.9" ]`, CUDA 13.4. Both `UnitTests` and `PipelineTest` pass with and without CUDA. The CUDA build reports `Found CUDA: 13.4.92 with GPU arch: 89`. The CUDA builds and an earlier no-CUDA build ran on a slightly older master. After rebasing onto current master I rebuilt only without CUDA, because CUDA dependencies aren't in the binary cache. An earlier revision, which skipped `PipelineTest` instead of patching the crash, also built with CUDA on top of #485208 (suitesparse 7.14.1). Before this change, that combination failed on `CUDA::curand`.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577422
base-commit: c4c49d9b94a6e75984cbb517136ca2b8566cad9f
