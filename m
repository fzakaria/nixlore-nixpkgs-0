From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.flashinfer: add missing cuda_nvrtc to cudaHome
Date: Fri, 06 Nov 2026 00:13:09 +0000
Message-ID: <583827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583827
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

FlashInfer's CUTLASS fused MoE module compiles `csrc/fused_moe/cutlass_backend/deepgemm_jit_setup.cu`, which includes `<nvrtc.h>` (through `csrc/nv_internal/tensorrt_llm/deep_gemm/jit_utils.cuh`), and links it with `-lnvrtc` (`flashinfer/jit/fused_moe.py`).
The JIT compiles against `$CUDA_HOME/include` and links from `$CUDA_HOME/lib64`, but `passthru.cudaHome` doesn't include `cuda_nvrtc`, so the module fails to build:
```
csrc/nv_internal/tensorrt_llm/deep_gemm/jit_utils.cuh:21:10: fatal error: nvrtc.h: No such file or directory
   21 | #include <nvrtc.h>
```
This breaks:
- `flashinfer-jit-cache`, whose build uses `CUDA_HOME = flashinfer-python.cudaHome`, whenever `cudaCapabilities` includes SM90 or SM100/SM103/SM107/SM110: the AOT build then compiles the CUTLASS fused MoE module.
- Run-time JIT compilation of that module with `CUDA_HOME` set to `cudaHome`, as `preCheck` does.

Adding `cuda_nvrtc` to `cudaHome` provides `include/nvrtc.h` and `lib/libnvrtc.so` (and `lib64` through the existing symlink).

This PR was written with the assistance of Claude Code (claude-opus-5-5).

cc @NixOS/cuda-maintainers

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583827
base-commit: ef5dd4f6aae6d9cd3dd776b7880b77c1a04881b9
