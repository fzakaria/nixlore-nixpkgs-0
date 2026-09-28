From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-oneapi-toolkit: use ocl-icd as the OpenCL loader
Date: Mon, 28 Sep 2026 11:03:08 +0000
Message-ID: <567831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567831
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toolkit ships its own OpenCL ICD loader (`compiler/2026.0/lib/libOpenCL.so.1.0.0`), which only looks for vendor files in `/etc/OpenCL/vendors`. NixOS puts them in `/run/opengl-driver/etc/OpenCL/vendors`, so SYCL, OpenMP offload's OpenCL plugin and the other OpenCL users in the toolkit find no OpenCL devices unless `OCL_ICD_VENDORS` is set.

nixpkgs' `ocl-icd` is built with `--enable-custom-vendordir=/run/opengl-driver/etc/OpenCL/vendors`. This replaces the bundled loader with a symlink to it. The file names are kept because `libomptarget` dlopens the unversioned `libOpenCL.so`; the existing `libOpenCL.so`/`libOpenCL.so.1` symlinks (and those in `2026.0/lib`) now reach ocl-icd as well. autoPatchelf resolves `libOpenCL.so.1` through these symlinks, so `ocl-icd` does not need to be in `buildInputs`.

Trade-off: on non-NixOS hosts, `/etc/OpenCL/vendors` is no longer read by default. `OCL_ICD_VENDORS` still works there, as it does for other nixpkgs packages that use ocl-icd.

Level Zero is out of scope: it still needs `/run/opengl-driver/lib` and intel-graphics-compiler's `lib` in `LD_LIBRARY_PATH`. Fixing that needs changes in three places: `level-zero` (its loader discovers drivers by scanning `LD_LIBRARY_PATH` and `/etc/ld.so.conf`, not its RUNPATH), `intel-compute-runtime` (`libze_intel_gpu.so` lacks IGC in its RUNPATH), and the toolkit (several libraries dlopen `libze_loader.so.1` without it in their RUNPATH). I plan to work on these next.

On its own, this has no visible effect: the OpenCL driver (`libigdrcl.so`) cannot load at all while autoPatchelf links the toolkit against the old libstdc++ bundled with vtune, which is fixed in #567830. The results below are with that fix applied, plus #567067 to compile C++.

cc @balsoft @kilyanni

### Verification

On x86_64-linux with an AMD Ryzen 9 9950X3D CPU and a pair of Arc Pro B70 (Battlemage) GPUs, without `OCL_ICD_VENDORS`. Both sides add `/run/opengl-driver/lib` and intel-graphics-compiler's `lib` to `LD_LIBRARY_PATH` for Level Zero.

| Test | #567830 + #567067 | + this PR |
|---|---|---|
| bundled `sycl-ls` | 2 Level Zero GPUs | 2 Level Zero + 2 OpenCL GPUs |
| SYCL vector add on OpenCL | core dump | pass |
| oneDNN ReLU (GPU) | core dump | pass |
| OpenMP offload with `LIBOMPTARGET_PLUGIN=OPENCL` (`OMP_TARGET_OFFLOAD=MANDATORY`) | core dump | pass on the GPU |

Unchanged:

- The other smoke tests (SYCL on Level Zero, oneMKL, TBB, IPP, crypto_mb, oneDPL, MPI, oneCCL, OpenMP offload with Level Zero, gdb, VTune) pass without `OCL_ICD_VENDORS` on both sides.
- All six `intel-oneapi-toolkit.tests` pass with the three PRs applied.
- With `OCL_ICD_VENDORS` set, all smoke tests, including VTune `hotspots`, `threading` and `xpu-offload`, pass on both sides.
- `ldd` over every ELF file in the output: no new unresolved dependency, both on its own against master and on top of #567830 .
- `libur_adapter_opencl.so`, `opencl-aot`, `ioc64` and `aocl-ioc64` now load `libOpenCL.so.1` from ocl-icd 2.3.5.

With the three PRs and no environment variables at all, llama.cpp's SYCL backend (built with `intel-oneapi-toolkit.stdenv`) runs on OpenCL on one GPU, including MTP speculative decoding (`Qwen3.5-0.8B-Q8_0.gguf` from `unsloth/Qwen3.5-0.8B-MTP-GGUF` on HF, commit `cf8a611f6ed2c2060046219a19f12cd3d5ecd67c`). On two GPUs it aborts with `Experimental P2P feature is not implemented for OpenCL adapter`, a limitation of Intel's Unified Runtime OpenCL adapter.

## AI disclosure

Claude Code with Opus 5.5 medium (Anthropic) found why OpenCL devices were missing, wrote the change and the test scripts, and drafted parts of this description. An adversarial review by Claude Code with Opus 5.5 medium (Anthropic) caught that removing the bundled loader broke OpenMP offload's OpenCL plugin, which led to the symlink approach. I reviewed the diff and the description in full, and ran the tests above myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567831
base-commit: 9b1183f06914aaea0a0cf0427a0d2476e96d8555
