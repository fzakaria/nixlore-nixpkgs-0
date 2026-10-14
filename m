From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cudaPackages.nvtx: build from source; python3Packages.nvtx: init at 0.2.16; cudaPackages.rmm: use nvtx
Date: Wed, 14 Oct 2026 00:56:16 +0000
Message-ID: <573836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573836
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds NVTX (https://github.com/NVIDIA/NVTX) from source for CUDA 12.9 and later instead of using the CUDA redistributable, renames `cudaPackages.cuda_nvtx` to `cudaPackages.nvtx`, makes `cudaPackages.rmm` use it, and adds `python3Packages.nvtx`.

## Changes

- **`cudaPackages.cuda_nvtx: rename to nvtx`**: The redistributable build moves to `nvtx/redist.nix` and keeps its pname, so this commit causes no rebuilds. `cuda_nvtx` becomes a deprecated alias, as `cuda_cccl` did for `cccl`. In-tree users are migrated.
- **`cudaPackages.nvtx: build from source for CUDA 12.9 and later`**: `nvtx/package.nix` selects the build.
  - **CUDA 12.9 and later:** the redistributable contains only the NVTX v3 headers and `libnvtx3interop`. `nvtx/source.nix` builds NVTX 3.6.0 from source instead, with the same output layout (`out`, `dev`, `include`, `lib`). It also installs NVTX's CMake package configuration (`nvtx3::nvtx3-c`, `nvtx3::nvtx3-cpp`) and the NVTXW loader.
  - **Not tied to a CUDA release:** nothing in the build uses the CUDA toolkit, so it uses `stdenv` and its name has no CUDA prefix (`nvtx-3.6.0`). The only CUDA-specific part is `markForCudatoolkitRootHook`, which marks the outputs so that `FindCUDAToolkit` finds them through `CUDAToolkit_ROOT`; that hook is the same derivation in every CUDA package set. So every set from 12.9 on shares one `nvtx` derivation, and it evaluates even where the set's `backendStdenv` doesn't (e.g. capabilities too old for CUDA 13).
  - **`libnvtx3interop`:** NVTX doesn't build it, so it's built from upstream's own test that exports the C API (see [Other languages](https://github.com/NVIDIA/NVTX#other-languages)). That test's minimal CUDA/OpenCL headers are used, so the library doesn't depend on a CUDA release. It exports the same 106 symbols, soname and symbol version as the CUDA 13.4 redistributable's, is named like it (`libnvtx3interop.so.1.1.0` with `.so.1` and `.so` links), and needs only glibc. `FindCUDAToolkit`'s `CUDA::nvtx3_interop` target finds it.
  - **CUDA 12.6 and 12.8:** they keep the redistributable, because it also contains the NVTX v2 headers and `libnvToolsExt`, which aren't open source. Their consumers aren't rebuilt.
  - **Header version:** consumers now get v3.6.0 headers. The redistributables' headers match upstream v3.1.1 (CUDA 12.9), v3.2.2 (13.0, with small differences), v3.4.0 (13.1 to 13.3) and v3.5.0 (13.4). Between these releases the C API only adds functions (64 to 97), and its implementation symbols are versioned.
- **`cudaPackages.rmm: use cudaPackages.nvtx`**: rmm vendored the NVTX 3.2.0 source through CPM, because the redistributable has no CMake package configuration. It now finds `nvtx3` 3.6.0 as a local package (`CPM: Using local package nvtx3@3.6.0`), and propagates it, since rmm's installed configuration finds `nvtx3`.
- **`python3Packages.nvtx: init at 0.2.16`**: built with `pyproject = true` from `python/` in the same NVTX source, against the C headers in `c/include` next to it; it uses nothing from the C/C++ build. It takes `cudaPackages_13.nvtx` only for its `src`, `pythonVersion` (the Python package is versioned independently, in `python/pyproject.toml`) and license, so it doesn't depend on the default `cudaPackages` or on CUDA at all: it evaluates with `cudaPackages` set to 12.8, with capabilities too old for CUDA 13, under cross-compilation (build tools from the build platform), and on darwin.

## Tests

`passthru.tests` for `cudaPackages.nvtx`:
- `upstream`: NVIDIA's CTest suite (C, C++, injection, exported API), 106/106 passing. It builds against NVTX's sources, not the installed outputs, so it checks the release being packaged. The CUDA cases are disabled because they need a GPU.
- `cmake`: builds programs against the installed NVTX package configuration and against `FindCUDAToolkit` (`CUDA::nvtx3`, `CUDA::nvtx3_interop`), then runs them with an injection library. This checks that range names reach the tool through both the header implementation and `libnvtx3interop`.

`python3Packages.nvtx` runs the upstream pytest suite (4,467 tests); its `passthru.tests.injection` runs the suite again with `--enable-injection`.

`passthru.updateScript` updates the version with `nix-update` (skipping the `-c-cpp` tags), then sets `passthru.pythonVersion` from `python/pyproject.toml` at the new tag. Tested with `maintainers/scripts/update.nix` after setting `pythonVersion` to an older value: it restored the current one and changed nothing else.

## Testing status

- `cudaPackages.nvtx` (CUDA 13.4 and 12.9, one derivation), its `upstream` and `cmake` tests (with CUDA 13.4 and 12.9), `cudaPackages_12_8.nvtx`, and `python3Packages.nvtx` with both test variants pass on aarch64-linux and x86_64-linux. `python312Packages.nvtx` passes on aarch64-linux.
- `cudaPackages.rmm` and its `cmake-config` test build on aarch64-linux (`cudaCapabilities = [ "12.1a" ]`) and x86_64-linux (`cudaCapabilities = [ "8.9" ]`).
- The rename commit causes no rebuilds (same `.drv` paths as master for torch, jax, cudnn-frontend and others), and the CUDA 12.8 consumers (`libnvshmem`, `cudatoolkit`, `cuda-samples`) are unchanged by the whole PR (rechecked on x86_64-linux after rebasing: `cuda-samples`, `libnvshmem`, `nccl-tests` and `octopus` keep master's `.drv` paths).
- `cudaPackages.cuda-samples` fails to build with CUDA 13.4 (`thrust::make_tuple` is gone from CCCL 3.4), the same way on master.
- Consumers on CUDA 13.4 build on aarch64-linux with `cudaCapabilities = [ "12.1a" ]`, all against the same `nvtx-3.6.0`: `python3Packages.torch`, `python3Packages.transformer-engine`, `python3Packages.cupy` and `cudaPackages.libnvshmem`. On a GB10, through `nixglhost`, under `cudaPackages.nsight_systems` 2026.3.2 (`nsys profile --trace=cuda,nvtx`), a small training step records `torch.cuda.nvtx.range_push`/`range_pop`, `torch.cuda.nvtx.range`, `torch.cuda.nvtx.mark`, the per-op ranges from `torch.autograd.profiler.emit_nvtx()` (`aten::addmm`, `AddmmBackward0`, and so on), and `nvtx.annotate` in a custom domain. `nvtx_gpu_proj_sum` projects the CUDA kernels onto those ranges.
- On x86_64-linux with `cudaCapabilities = [ "8.9" ]`, the same consumers build (`torch`, `transformer-engine`, `cupy`, `libnvshmem`), along with `nvtx`, its `upstream` and `cmake` tests, `python3Packages.nvtx` and its `injection` test, and `rmm` with its `cmake-config` test. On an RTX 4090 (driver 615.71.09), the same training step under the same `nsys` records the same ranges (`check_range_push`, `check_range_ctx`, `aten::addmm`, `AddmmBackward0`, `check_domain:check_python_nvtx`), and `nvtx_gpu_proj_sum` projects the CUDA kernels onto the torch ranges. This ran outside the build sandbox: `nsys profile` exits with "LinuxPerf: Can't open online cpu information" in the sandbox, even with `--sample=none --cpuctxsw=none`, because the sandbox has no `/sys`.
- Not run: `nixpkgs-review`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573836
base-commit: 14aa882930c71ba2693a74d2e1b98c94263a87b7
