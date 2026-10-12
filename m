From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.cuda-bindings: search LD_LIBRARY_PATH before the driver link
Date: Mon, 12 Oct 2026 20:10:02 +0000
Message-ID: <573342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573342
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cuda-bindings` loads `libcuda.so.1` and `libnvidia-ml.so` from the NixOS driver link by absolute path. Libraries that carry the driver link in their RUNPATH (torch, NCCL and the like) still honour `LD_LIBRARY_PATH`, because the dynamic linker searches it first. An absolute `dlopen` path doesn't. So on non-NixOS hosts where the driver is exposed through `LD_LIBRARY_PATH` (nixglhost, container runtimes), every `cuda.bindings` driver and NVML call fails with `OSError: /run/opengl-driver/lib/libcuda.so.1: cannot open shared object file`.

Callers that probe the GPU through `cuda.bindings` then fall back without saying so. The CUTLASS DSL's `detect_gpu_arch` logs the failure at info level and compiles for its default `sm_100a`. On a GB10 (SM 12.1), `flash-attn-4` kernels compiled that way fail to launch with `cudaErrorNoKernelImageForDevice`.

This changes the driver loads in the per-version patches. In the 13.4 patch, there are three: `driver_linux.pyx`, `nvml_linux.pyx`, and the `libcuda` preload in `runtime_linux.pyx`. The 12.9, 13.1, 13.2 and 13.3 patches load only NVML by absolute path (`nvml_linux.pyx`, or `_nvml_linux.pyx` in 13.1), so they change only that load; those versions load `libcuda` by soname upstream, and the patches leave it alone. 13.0 has no NVML module. Each changed load now tries the soname first (`libcuda.so.1`, `libnvidia-ml.so.1`) and falls back to the configured path, which is the dynamic linker's order for a RUNPATH-linked library. On NixOS the soname lookup finds nothing (no `LD_LIBRARY_PATH`, no `ld.so.cache` entry), and the driver link is used as before. Libraries that come from the Nix store (cudart, nvrtc, nvJitLink and so on) are unchanged.

A second commit fixes `passthru.gpuCheck`, which was built from the `cuda-bindings` function argument, the package before any override. So `(cuda-bindings.override { cudaPackages = cudaPackages_12_9; }).gpuCheck` actually tested the default 13.4 build. It now uses `finalAttrs.finalPackage.overrideAttrs`, as `cuda-cccl` does, and the unused argument is dropped.

## Things done

- Built on platform:
  - [x] x86_64-linux (`config.cudaSupport = true;`, CUDA 13.4, on a remote builder with no GPU: build and `pythonImportsCheck` only; the 12.9 to 13.3 variants weren't built on x86_64)
  - [x] aarch64-linux (`config.cudaSupport = true; config.cudaCapabilities = [ "12.1a" ];`): CUDA 13.4 (`cuda-bindings` 13.4.3), and `cuda-bindings.override { cudaPackages = cudaPackages_<v>; }` for 12.9, 13.1, 13.2 and 13.3
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests]: `passthru.gpuCheck` (the package's own test suite on a GPU): **543 passed, 21 skipped**, 16 deselected, built with `nix build --option sandbox false` on a GB10 (SM 12.1, Ubuntu, driver 615.71.09) whose `system-features` include `cuda`. The host isn't NixOS, so I copied its driver libraries into `/run/opengl-driver/lib` (with `RUNPATH=$ORIGIN`, as the NixOS driver package has). The Nixpkgs used had my other open CUDA PRs applied (#573069, #573071, #573342, #573349, #573384, #573385, #573245, #559522), plus a newer torch (2.14, scikit-build-core) in place of `python3Packages.torch`. Not run inside the sandbox. With the driver link populated, this exercises the unchanged fallback path; the `LD_LIBRARY_PATH` case is covered below.
    - The same check for the other patched versions, using the fixed `gpuCheck` on `cuda-bindings.override { cudaPackages = cudaPackages_<v>; }`, compared with the same expression on master (with the `gpuCheck` fix applied by hand there):
      - 12.9: 245 passed, 2 failed; master: the same 2 failures.
      - 13.1: 254 passed, 2 failed; master: the same 2 failures.
      - 13.2: 328 passed.
      - 13.3: 387 passed, 6 failed; master: the same 6 failures.
    - The 12.9 and 13.1 failures are `tests/nvml/test_pynvml.py::test_device_get_memory_info` and `::test_device_get_pcie_throughput`, which raise NVML `NotSupportedError` on GB10 (unified memory, no PCIe link).
    - The 13.3 failures are six `tests/test_examples.py` examples (`conjugate_gradient_multi_block_cg`, `global_to_shmem_async_copy`, `simple_cuda_graphs`, `simple_cubemap_texture`, `clock_nvrtc`, `system_wide_atomics`), which fail in `cudaSetDevice` with `cudaErrorInsufficientDriver`.
    - All of these failures also happen on master, so this PR doesn't introduce them.
    - The NVML change in those versions was also checked directly: under nixglhost each version's NVML came from nixglhost's directory (via `LD_LIBRARY_PATH`), and without it from the driver link, both reporting driver 615.71.09.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - On a non-NixOS host (Ubuntu, driver 615.71.09) with the driver exposed by nixglhost, in `python3.withPackages (ps: [ ps.cuda-bindings ps.nvidia-cutlass-dsl ])`:
    - before: `cuInit` raises the `OSError` above, and `cutlass.base_dsl.env_manager.detect_gpu_arch("CUTE_DSL")` returns `sm_100a`;
    - after: `cuInit` returns `CUDA_SUCCESS`, `cuDeviceGetCount` returns 1, NVML reports driver `615.71.09`, and `detect_gpu_arch` returns `sm_121a`;
    - without nixglhost (no driver reachable), loading falls through to the driver-link path and fails exactly as before.
  - The package's own `tests/test_cuda.py`, `tests/test_cudart.py` and `tests/nvml/` (the suites `passthru.gpuCheck` runs), run from the 13.4.3 source tree on a GB10 under nixglhost, outside the sandbox:
    - master: pytest exits with status 4 before running anything, because collection fails with `OSError: /run/opengl-driver/lib/libnvidia-ml.so: cannot open shared object file`;
    - this branch: `175 passed, 19 skipped`.
  - Not tested on NixOS. There the soname lookup has nothing to find, so behaviour falls back to the unchanged driver-link path.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573342
base-commit: e76ae67f86179f5e3cd54c7466717211237f7a1b
