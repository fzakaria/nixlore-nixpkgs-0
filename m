From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cudaPackages_13_5: init at 13.5.0
Date: Wed, 04 Nov 2026 17:06:53 +0000
Message-ID: <583239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **cudaPackages_13_5: init at 13.5.0** ([Release notes](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html))
- **python3Packages.cuda-bindings: add CUDA 13.5 support** ([Diff](https://github.com/NVIDIA/cuda-python/compare/v13.4.4...v13.5.0), [Changelog](https://nvidia.github.io/cuda-python/cuda-bindings/latest/release/13.5.0-notes.html))
- **rapids-cmake: accept newer CCCL releases**
- **cudaPackages.nvimgcodec: 0.9.0 -> 0.10.0** ([Diff](https://github.com/NVIDIA/nvImageCodec/compare/v0.9.0...v0.10.0), [Changelog](https://github.com/NVIDIA/nvImageCodec/releases/tag/v0.10.0))

Supersedes #583245. `cudaPackages_13` (and thus `cudaPackages`) still points to 13.4; switching the default is left for a follow-up.

Notes:
- CUDA 13.5 adds/drops no GPU architectures, and its host compiler bounds (GCC 6–16, Clang 7–22) are the same as 13.4's.
- Fixes needed by the 13.5 releases:
  - `libcurand` 10.4.5 now links against `libcudart.so.13`
  - `nsight_systems` 2026.5.2 links against Boost 1.91
  - `cuda-samples` needs an explicit `thrust/tuple.h` include with CCCL 3.5
- `cuda_compat` comes from driver 620.70.06, the first driver manifest that lists it.
- `cuda_documentation` is no longer in the manifest.
- rapids-cmake 26.08 calls `find_package(CCCL 3.4.3 EXACT)`, rejecting CUDA 13.5's CCCL 3.5.0; `EXACT` is dropped so RAPIDS 26.08 configures with newer CCCL releases.
- cuda-bindings 13.5.0 moved its sources to `cuda_bindings_13/` (NVIDIA/cuda-python#3147). `tests/test_build_hooks.py` (new, tests the build backend from the source tree) is skipped.
- nvImageCodec 0.10 has breaking C API changes; DALI 2.4.0 gets the compatibility commit from NVIDIA/DALI#6608 (vendored, still open upstream).

Testing:
- `cudaPackages_13_5`: redistributables built on x86_64-linux and aarch64-linux, `gpuCheck`s of `cuda_nvcc` and `saxpy` pass.
- `python3Packages.cuda-bindings.gpuCheck` with CUDA 13.5: 643 passed, 0 failed.
- `cudaPackages_13_5.rmm` builds against CCCL 3.5.0.

Assisted by Claude Code (claude-opus-5-5).

cc @nixos/cuda-maintainers

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583239
base-commit: d83d07e2c34b7a899b5566e8dac51ca2adbd5216
