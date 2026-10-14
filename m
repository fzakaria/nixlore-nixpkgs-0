From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cudaPackages.nvcomp: 5.3.0 -> 6.0.0, add gpuCheck
Date: Wed, 14 Oct 2026 20:45:29 +0000
Message-ID: <574138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574138
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvCOMP [6.0.0](https://docs.nvidia.com/cuda/nvcomp/release_notes.html) (2026-10-13) for every package set; the manifest has the same platforms and CUDA 12/13 variants as 5.3.0 (no linux-aarch64).

Compatibility ([requirements](https://docs.nvidia.com/cuda/nvcomp/installation.html), and `cuobjdump` of the libraries):

| | CUDA 12 variant | CUDA 13 variant |
|---|---|---|
| CUDA (dynamic / static) | ≥ 12.0 / ≥ 12.5 | ≥ 13.0 / ≥ 13.1 |
| SASS | sm_70–sm_120, including sm_87 (Orin) | sm_75–sm_120, including sm_110 (Thor) |
| PTX | compute_120 | compute_120 |

So every package set is covered, except that NVIDIA lists CUDA 13.1 as the minimum for the static library, which `cudaPackages_13_0` ships (as it did with 5.3.0). The existing compute capability ≥ 7.0 assertion still holds. Availability is unchanged in every set on x86_64-linux and aarch64-linux, for Orin (8.7) and Thor (11.0).

**Breaking:** the soname is now `libnvcomp.so.6`, and the C API changed (e.g. `*GetTempSizeAsync` → `*GetTempSize`, now taking a `cudaStream_t`; reworked Cascaded options). nvCOMP 6.0 can't decompress HLIF or low-level Cascaded data from earlier releases, and the ANS format changed. Nothing in Nixpkgs depends on `nvcomp`. 6.0 also ships `bin/nvlzcat`.

The second commit adds `passthru.gpuCheck`, which compresses and decompresses a batch with the batched LZ4 C API on the GPU and checks the result (moving the expression to `nvcomp/package.nix` next to its source).

## Testing

- Builds (all outputs) for all eight package sets on x86_64-linux, and for CUDA 12.9, 13.0, and 13.4 on aarch64-linux.
- `gpuCheck` passes on a GB10 (SM 12.1) with CUDA 12.9, 13.0, and 13.4 (8 × 64 KiB, all chunks successful, identical output); `nvlzcat` decompresses a gzip stream.
- The move leaves the `nvcomp` derivations unchanged.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574138
base-commit: 27df333df15c891c464f53590d190a6f38ef0063
