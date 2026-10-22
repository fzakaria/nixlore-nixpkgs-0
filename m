From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cudaPackages.nvimgcodec, cudaPackages.dali, python3Packages.nvidia-dali: init at 0.9.0, 2.4.0, 2.4.0
Date: Thu, 22 Oct 2026 06:14:20 +0000
Message-ID: <577197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577197
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages NVIDIA DALI 2.4.0 from source:

- `cudaPackages.nvimgcodec`: init at 0.9.0 (DALI 2.4.0 requires `>= 0.9.0, < 0.10.0`).
- `cudaPackages.dali`: init at 2.4.0, the C++ libraries, so the heavy build isn't repeated per Python version.
- `python3Packages.nvidia-dali`: init at 2.4.0, the Python bindings, built against `cudaPackages.dali`. Its version and source are `cudaPackages.dali`'s, so its update script is dali's, run on `cudaPackages.dali` (`attrPath`): updating either updates both.

Upstream changes applied, all vendored except the merged NVIDIA/DALI#6550, which is fetched with `fetchpatch2` (provenance in `package.nix`):
- nvCOMP 6 support, from https://github.com/NVIDIA/DALI/pull/6530 (open, draft): Nixpkgs has nvCOMP 6, DALI 2.4.0 expects 5.
- CUDA library header lookup, from https://github.com/NVIDIA/DALI/pull/6550 (merged after 2.4.0).
- Warn instead of failing when the decoder's thread pool can't set CPU affinity (no `/sys` in the sandbox), from https://github.com/NVIDIA/DALI/pull/6552 (open).
- CV-CUDA links cuSOLVER/cuBLAS only for FindHomography, which DALI doesn't build (https://github.com/CVCUDA/CV-CUDA/issues/302); CV-CUDA takes no outside contributions, so the fix is a commit on my fork.

Header-only libraries come from Nixpkgs instead of the submodule copies: Boost.Preprocessor, CUTLASS (4.8.1; DALI pins 4.7.1), DLPack and RapidJSON for DALI, and NVTX and Boost.Preprocessor for nvImageCodec. Only the CV-CUDA, FFTS fork and COCO API submodules, which Nixpkgs doesn't have, are fetched; the replaced and unused ones, and any that a later version adds at another path, aren't (the source's NAR shrinks from 489 MB to 279 MB).

For review: the distribution is `nvidia-dali`, not `nvidia-dali-cuda130`, since `cudaPackages` selects the CUDA version; GCS support is off because it needs google-cloud-cpp >= 3.0.

Testing: all three build on x86_64-linux (CUDA 13.4, Python 3.14, `cudaCapabilities = [ "8.9" ]`), and `passthru.gpuCheck` passes on an RTX 4090: GPU JPEG decode, resize, a CV-CUDA blur and nvCOMP LZ4 inflate. With CUTLASS 4.8.1, DALI's GPU Gaussian blur (a CUTLASS GEMM) matches the CPU one. The update scripts change nothing at 0.9.0 and 2.4.0 (DALI's `-dev` tags are skipped). Not tested: aarch64, CUDA 12, video.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577197
base-commit: 847a58f3686a3d14dffc9b8f04a8b411fb7ea729
