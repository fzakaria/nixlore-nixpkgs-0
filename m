From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.libcublas: use standalone cuBLAS releases
Date: Wed, 14 Oct 2026 19:09:30 +0000
Message-ID: <574103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574103
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA publishes [standalone cuBLAS releases](https://developer.download.nvidia.com/compute/cublas/redist/) between CUDA releases. Per the [cuBLAS patch release notes](https://docs.nvidia.com/cuda/cublas-patch-release-notes/), each "applies to" one CUDA toolkit update (e.g. 13.8.1 "Applies to CUDA Toolkit 13.4 Update 1"), which ships the same cuBLAS major.minor; they export the same symbols as the cuBLAS shipped with CUDA. They fix wrong results: 13.8.1 and 13.8.2, for example, fix incorrect cuBLASLt Grouped GEMM results on Blackwell and Rubin, GEMMs with `beta != 0` under concurrent load on Blackwell and Rubin, and FP64 emulation. Later CUDA updates don't pick them up: CUDA 13.4 Update 3 (2026-10-13) still ships cuBLAS 13.8.0.4, two weeks after 13.8.1.

A package set pins a standalone release only when it is a newer patch release of its CUDA release's cuBLAS (same major.minor, higher version). Otherwise evaluation fails, so a CUDA update that ships a newer cuBLAS must drop or update the pin, rather than the pin being silently ignored. Standalone releases are not always newer than CUDA's (12.9, 13.0), so those sets have no pin. `libcublas` uses the pin where it has a build for the host. Standalone releases have no linux-aarch64 builds, so pre-Thor Jetson with CUDA 12.8 keeps CUDA's; with CUDA 13.2 and later, Orin uses the linux-sbsa build. `libcublas.passthru.redistName` shows the source (`cublas` or `cuda`).

| Package set | CUDA's cuBLAS | Newest standalone | Pinned |
|---|---|---|---|
| `cudaPackages_12_6` | 12.6.4.1 | — | — |
| `cudaPackages_12_8` | 12.8.5.5 | 12.8.5.7 | 12.8.5.7 |
| `cudaPackages_12_9` | 12.9.2.10 | 12.9.2.7 (older) | — |
| `cudaPackages_13_0` | 13.1.1.3 | 13.1.1.2 (older) | — |
| `cudaPackages_13_1` | 13.2.2.2 | 13.2.2.2 (same) | — |
| `cudaPackages_13_2` | 13.4.1.3 | 13.4.2.4 | 13.4.2.4 |
| `cudaPackages_13_3` | 13.6.0.2 | 13.6.2.16 | 13.6.2.16 |
| `cudaPackages_13_4` | 13.8.0.4 | 13.8.2.12 | 13.8.2.12 |

Compatibility: NVIDIA publishes no cuBLAS-specific compatibility matrix. Matching on cuBLAS major.minor follows the patch notes' "Applies to" pairing, and the standalone manifests' `cuda_variant` fixes the CUDA major. Driver requirements are per CUDA major ("Existing CUDA 13.x applications run on drivers >=580 under CUDA minor version compatibility", [CUDA release notes](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)), and [minor version compatibility](https://docs.nvidia.com/deploy/cuda-compatibility/minor-version-compatibility.html) allows newer libraries "provided they are all from the same major release family", so nothing is gated on the driver.

The standalone archives lack `lib/stubs` and the pkg-config file, which oneMath and pkg-config users need, so `libcublas` generates them from the standalone archive alone. Like NVIDIA's, the stubs have the libraries' sonames and define their versioned functions, each printing a warning; the build fails if a stub's exports differ from its library's. The generated `cublas-<major.minor>.pc` matches CUDA's after the usual pkg-config fixups.

`cudaPackages_12_6`, `_12_9`, `_13_0` and `_13_1` are unchanged, as is Jetson with CUDA 12. `cudaPackages_13_4` is the default, so this rebuilds its CUDA consumers, and those of `cudaPackages_12_8`, `_13_2` and `_13_3`.

## Testing

This revision drops the 12.9, 13.0 and 13.1 pins (and their manifests) and makes an older or equal pin an evaluation error, instead of falling back to CUDA's:
- `libcublas` has the same derivation as at the previous revision (`8e058bd1`) for every set on x86_64-linux, aarch64-linux, and aarch64 Jetson (`cudaCapabilities = [ "8.7" ]`).
- Overriding the CUDA 13.4 pin's version to 13.8.0.4 (equal), 13.8.0.3 (older) or 13.6.2.16 (different minor) fails evaluation with `libcublas: standalone cuBLAS … is not a newer patch release of CUDA's cuBLAS 13.8.0.4; drop or update the cublas pin`.

So the following, from `8e058bd1` (13.8.2.12 for CUDA 13.4; Gaetan Lepage updated the pin from 13.8.1.7 and rebased), still applies:
- Evaluated `cudaPackages_<x>.libcublas` for every set on x86_64-linux and aarch64-linux (the table above). On aarch64 Jetson (`cudaCapabilities = [ "8.7" ]`), the CUDA 12 sets use CUDA's, 13.0 and 13.1 reject 8.7 as before, and 13.2 to 13.4 use the standalone release.
- `cudaPackages_13_4.libcublas` builds on aarch64-linux and x86_64-linux. On both, the generated stubs export the same symbols as the libraries and as CUDA 13.4.3's stubs (13.8.0.4), and the libraries export the same symbols as 13.8.0.4's (757 in `libcublas`, 223 in `libcublasLt`). The installed `cublas-13.4.pc` matches CUDA's apart from store paths.
- An SGEMM program built with `pkg-config cublas-13.4 cudart-13.4` reports cuBLAS 13.8.2 (`130802`) at run time and matches a CPU reference on a GB10 (SM 12.1, aarch64) and an RTX 4090 (SM 8.9, x86_64).

Previous revision (13.8.1.7 for CUDA 13.4; the other pins are unchanged):
- aarch64-linux: `libcublas` built for 13.2 and 13.4, with stubs matching the libraries' exports; the SGEMM program reported 13.8.1 at run time on a GB10.
- x86_64-linux: `libcublas` built for 12.8 and 13.3, with stubs matching the libraries' exports. The `cuda-library-samples` cuBLAS samples compiled and linked against 13.6.2.16. The test derivation then failed in its installPhase (no `install` target). With CUDA 12.8, nvcc rejected GCC 14's libstdc++ headers before reaching any cuBLAS code. Neither failure involves cuBLAS.

The first revision (13.2 to 13.4 only), on aarch64-linux: `libcublas` had the same files as master's; the stubs exported the same symbols as the real libraries and as CUDA's stubs; the installed `.pc` files matched CUDA's apart from store paths; and a program linked only against the stubs ran correctly with the real library. Cross evaluation (x86_64 → aarch64) and oneMath evaluated.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574103
base-commit: d1b0769a170042c82fc576225815383fb5b1e1fe
