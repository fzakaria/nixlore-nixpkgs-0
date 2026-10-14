From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.mathdx: init at 26.06.1
Date: Wed, 14 Oct 2026 19:09:40 +0000
Message-ID: <574105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574105
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[MathDx](https://developer.nvidia.com/mathdx) bundles NVIDIA's device-side math libraries (cuBLASDx, cuFFTDx, cuRANDDx, cuSolverDx, nvCOMPDx) with CMake package configuration files and the CUTLASS release NVIDIA tests them with.

NVIDIA publishes one archive per CUDA major version, for all platforms: 26.06.1 for CUDA 13 (13.0 and newer) and 25.06.1, the last release for CUDA 12 (12.6.3 and newer). They're under the `cublasdx` redistributable directory, but NVIDIA publishes no `redistrib_*.json` for them, so, as for TensorRT, the manifests in `_cuda/manifests/cublasdx` are made by hand (each with a `linux-all` entry), and each package set selects one (`cublasdx = "25.06.1"` for CUDA 12, `"26.06.1"` for CUDA 13). `cublasdx` is added to `_cuda.db.redistNames`; `mkRedistUrl` needs no change. The package is built with `buildRedist`. It keeps the archive's layout in `out`, since the CMake package configuration files locate the headers, libraries and bundled CUTLASS relative to themselves, and moves `doc` and `example` to the `doc` output. It deletes cuFFTDx's example Makefiles: in 26.06.1, two of them default `CUDA_PATH` to `/usr/local/cuda`, and they all assume a CUDA Toolkit layout; the same examples build with CMake, as in the `gpuCheck`. `warp-lang`'s `libmathdx` is a separate product and is unchanged.

`passthru.gpuCheck` builds NVIDIA's example projects against the package and runs one example per library. It follows the examples' own CMake conditions: cuBLASDx's TRSM is skipped for architecture-specific targets before CUDA 13.2 (NVBUG5504462), and cuSolverDx on aarch64 before CUDA 12.8. It passes `-L<cuda_cudart>/lib` because nvlink doesn't find `libcudadevrt` when device-linking; that belongs in `cuda_nvcc`'s `nvcc.profile`.

With CUDA 12, the cuSolverDx example's device link needs #574119.

## Testing

- Builds on aarch64-linux and x86_64-linux (25.06.1 and 26.06.1).
- After the switch to `buildRedist`, `out` holds the same entries as before (`external`, `include`, `lib`, `LICENSE.txt`, `src`), and the `gpuCheck`s were rerun: CUDA 13.4 on the GB10, and every row below on the RTX 4090.
- `gpuCheck` on a GB10 (SM 12.1):
  - passes with CUDA 13.4 and 13.0 (13.0 without TRSM);
  - passes with CUDA 12.9 with #574119 (cuSolverDx fails to device-link without it).
- CUDA 12.8 (`12.0`) and 12.6 (`9.0`) can't target SM 12.1: their examples build, but NVIDIA's examples refuse to run on an SM they weren't compiled for.
- `gpuCheck` on an RTX 4090 (SM 8.9, x86_64-linux):
  - passes with CUDA 13.4 and 13.0, both including TRSM (`trsm_block`), since `8.9` isn't an architecture-specific target;
  - passes with CUDA 12.9, 12.8 and 12.6 with #574119, running all four examples including cuSolverDx's `posv_batched`. Without it, `posv_batched` fails to device-link with all three (`nvlink fatal   : elfLink linker library load error`), so #574119 is needed on x86_64-linux too.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574105
base-commit: dbd2953da39ad1f98c7da4f3a33dff7ef9c84481
