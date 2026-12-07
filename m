From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.hasktorch-CudaHashMap: build with CUDA
Date: Mon, 07 Dec 2026 23:06:27 +0000
Message-ID: <598994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598994
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hasktorch-CudaHashMap can't build in Nixpkgs. Its system libraries (`cuco_wrapper`, `cuda`, `cudart`, `nvrtc`) are all `null` in hackage-packages.nix. Its custom `Setup.hs` builds `cbits/` with CMake, which downloads CPM and NVIDIA's cuCollections (`dev` branch) at configure time. And its default CUDA architectures include sm_70, which CUDA 13 no longer supports.

This builds it in CUDA mode (`config.cudaSupport`, e.g. `pkgsCuda`). CMake uses `cudaPackages.cuco` instead of the download, and Nixpkgs' CUDA architectures. `Setup.hs` gets cmake and nvcc, the libtorch headers via `LIBTORCH_HOME`, the libcuda stub for linking and `autoAddDriverRunpath` for the driver at runtime, and `cudart`/`nvrtc` come from cudaPackages. Its tests need a GPU, so they're disabled. Without `cudaSupport` it's marked broken, since it needs the CUDA build of libtorch.

Tested on x86_64-linux with `pkgsCuda`, together with #598796, which hasktorch needs on haskell-updates. It builds, and on an RTX 4090 both the example program and the package's test suite (run outside the sandbox) pass. In the same configuration, libtorch-ffi and hasktorch build against the CUDA libtorch.

AI disclosure: Claude Code (Claude Opus 5.5) was used in the process.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598994
base-commit: ace70a818664f6a4b0d96e9ab786063cdd1fb087
