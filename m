From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 08:39:05 +0000
Message-ID: <575183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `syclSupport` to `llama-cpp` and a `llama-cpp-sycl` package, following `llama-cpp-vulkan` and `llama-cpp-rocm`. The SYCL build uses `intel-oneapi-toolkit.stdenv` and links oneMKL, oneDNN and the Level Zero loader, which CMake finds without extra flags.

Two things differ from the other backends.

- Fortify is disabled for the SYCL build. Otherwise the device code references `__memcpy_chk`, and the GPU driver fails to compile the kernels at runtime (`Unresolved Symbol <__memcpy_chk>` in `GET_ROWS`). #575156 drops fortify from device code only in `intel-oneapi-toolkit.stdenv`, and I will remove this once it is merged.
- The tests run with `GGML_SYCL_USE_ASYNC_MEM_OP=0`. Without it, the SYCL backend calls `std::exit(1)` in a check that queries the devices outside its error handling, so 21 of the 48 tests fail in the sandbox. With it, all 48 pass.

With `syclSupport`, `meta.license` adds Apache-2.0 WITH LLVM-exception for the parts of the SYCL backend that come from LLVM, `meta.platforms` is limited to those of `intel-oneapi-toolkit`, and `cudaSupport` defaults to false, since a CUDA build would replace the oneAPI stdenv. Enabling both explicitly is marked broken.

For the other variants this only adds `-DGGML_SYCL:BOOL=FALSE` and an empty `hardeningDisable`, so they rebuild. I built `llama-cpp-rocm` from this `package.nix` on an RX 6700 XT (gfx1031), on top of the Nixpkgs revision that machine runs. All 48 tests pass, and `llama-bench` and `llama-completion` run on the GPU without `HSA_OVERRIDE_GFX_VERSION` (pp128 5652 t/s, tg32 202 t/s with the same model as below). I do not plan to test CUDA or Metal.

Running on NixOS without `LD_LIBRARY_PATH` also needs #575154 (`level-zero`) and #575155 (`intel-compute-runtime`).

I have also opened #575182 to add myself as a maintainer of `llama-cpp`.

### Verification

On x86_64-linux with an AMD Ryzen 9 9950X3D CPU and a pair of Arc Pro B70 (Battlemage) GPUs, without any environment variables. To use the `intel-compute-runtime` fix without rebuilding the system, `/run/opengl-driver` was replaced by a copy pointing to the fixed driver with bubblewrap.

| Test | + #575154 | + #575154, #575155 |
|---|---|---|
| `llama-cli --list-devices` | aborts in `intel-compute-runtime` | 2 GPUs |
| `llama-bench -m Qwen3.5-0.8B-Q8_0.gguf -ngl 99 -sm layer` on `level_zero:gpu:0` and `:1` | aborts in `intel-compute-runtime` | pp128 6840 t/s, tg32 314 t/s |
| `llama-completion` with the same model, `--temp 0` | aborts in `intel-compute-runtime` | lists the planets in order |

The model is `Qwen3.5-0.8B-Q8_0.gguf` from `unsloth/Qwen3.5-0.8B-MTP-GGUF` on HF, commit `cf8a611f6ed2c2060046219a19f12cd3d5ecd67c`.

On top of #575156, the same build without `hardeningDisable` runs `llama-bench` and `llama-completion` (pp128 6335 t/s, tg32 316 t/s).

## AI disclosure

The SYCL build comes from my overlay. Claude Code with Opus 5.5 medium (Anthropic) turned it into `syclSupport` following `llama-cpp-vulkan`, found which settings from the overlay are no longer needed, found why the tests fail in the sandbox and how to avoid it, and drafted parts of this description. I decided to pass `GGML_SYCL` and set `hardeningDisable` in the same way as for the other backends, although the other variants rebuild. I reviewed the diff and the description in full.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575183
base-commit: 418fbe00d2e7e710b8636c028e5590fa83122ae3
