From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.cuda-core: fix gpuCheck
Date: Tue, 13 Oct 2026 03:12:34 +0000
Message-ID: <573466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573466
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.cuda-core.passthru.gpuCheck` (the package with `doCheck = true` and `requiredSystemFeatures = [ "cuda" ]`) fails before running any tests. This fixes it in four steps; each problem only shows up once the previous one is fixed.

1. **Build failure:**
   - **Cause:** `gpuCheck` added CCCL to the `symlinkJoin` used as `CUDA_HOME` for the build. `cuda/core/_cpp/tensor_map.cpp` checks `__has_include(<cuda/tma>)`, and with CCCL visible it compiles in a CCCL-based TMA descriptor path instead of the driver-API one. That path needs `crt/host_defines.h`, so the build failed. With `cuda_crt` added, it builds but fails to import with `undefined symbol: cudaGetErrorString`.
   - **Upstream never compiled that path:** the CUDA Toolkit keeps CCCL in `include/cccl/`, which the build doesn't add, and the 1.0.1 wheels contain only the fallback. Upstream has since disabled it on purpose in NVIDIA/cuda-python#2777 ("Until now, this code was never used (if it got compiled it lead to errors)"), pending NVIDIA/cccl#11231. This backports that commit with `fetchpatch`, so the build no longer depends on whether CCCL is on the include path.
   - **I tried enabling it instead.** Linking `_tensor_map` against cudart is enough for the import, but the path also passes NULL strides that CCCL rejects with DLPack ≥ 1.2, and it hits a CCCL bug in the innermost-box 16-byte check that's fixed only in CCCL 3.5.0 (NVIDIA/cccl#10546; we have 3.3.4).
   - **Build `CUDA_HOME`:** now `lib.getInclude cuda_cudart`, a single store path with no `symlinkJoin`. It's only used to read the CUDA major version from `cuda.h` and as an include directory.
2. **Splayed headers for NVRTC:** the tests (`tests/helpers/__init__.py`) and two examples (`thread_block_cluster.py`, `tma_tensor_map.py`) build the include paths they pass to NVRTC from `$CUDA_HOME/include` and `$CUDA_HOME/include/cccl`, assuming one toolkit root. NVRTC doesn't see the cc-wrapper's flags, and cuda-pathfinder can't locate CTK headers in separate prefixes. `cuda-include-paths.patch`, filled in with `replaceVars`, points them at the `cccl` and `cuda_cudart` include directories instead. It's in `patches` under `lib.optionals finalAttrs.doInstallCheck`, so the regular package doesn't depend on `cccl` (its output path is unchanged by the patch).
3. **Collection errors:**
   - The tests import `cuda.bindings._test_helpers`. It's in the cuda-python monorepo at the `cuda-core-v1.0.1` tag, but not in the cuda-bindings 13.4.3 that's packaged. `preCheck` copies it from the source tree as a top-level module, and the four imports are rewritten to use it.
   - `tests/test_utils.py` uses `@pytest.mark.parametrize("in_arr,", ...)` with a bare NumPy array among the values; with the trailing comma, pytest 9 unpacks it into several values. The comma is removed.
4. **Test failures:**
   - The checkpoint scenarios run in a child `python -I`, which ignores `PYTHONPATH` and can't import pytest. `-I` is dropped.
   - Disabled, because cuda-bindings 13.4 has enum members this cuda.core release doesn't map yet (`BRAND_NVIDIA_NPU`, `NvlinkVersion.VERSION_6_0`, `EVENT_REASON_BOARD_LIMIT`, …):
     - `test_wrapper_covers_all_binding_members`;
     - `test_clock_event_reasons`, where the driver reports bit 1024 and cuda.core raises `ValueError: Unknown clock event reason bit: 1024`.
   - Disabled `test_arch_constraints_hopper_plus`: it assumes green-context SM partitions of at least 8 on compute capability ≥ 9.0, and a GB10 (12.1) reports 2.

Without `doCheck`, the regular package's build inputs are unchanged; it's rebuilt only because `CUDA_HOME` and `preCheck` changed.

## Things done

- Built on platform:
  - [x] x86_64-linux (`config.cudaSupport = true;`, on a remote builder with no GPU: the regular package)
  - [x] aarch64-linux (`config.cudaSupport = true; config.cudaCapabilities = [ "12.1a" ];`, CUDA 13.4)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests]: `passthru.gpuCheck`: **3256 passed, 171 skipped**, 33 deselected, 2 xfailed. `passthru.tests.import-clean-env` passes. Built with `nix build --option sandbox false` on a GB10 (SM 12.1, Ubuntu, driver 615.71.09) whose `system-features` include `cuda`. The host isn't NixOS, so I copied its driver libraries into `/run/opengl-driver/lib` (with `RUNPATH=$ORIGIN`, as the NixOS driver package has). Not run inside the sandbox.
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

This change and PR description were prepared with Claude Code (Claude Opus 5.5).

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573466
base-commit: c01a60ea472054326cbfba1e43805b3a6f55bc1b
