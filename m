From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.cuda_compat: add redist to support CUDA>=13.4
Date: Tue, 03 Nov 2026 00:10:31 +0000
Message-ID: <582479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582479
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Starting with CUDA 13.4, NVIDIA removed `cuda_compat` from the CUDA redist manifest (`redistrib_13.4.3.json` only lists the Jetson-only `cuda_compat_orin`).
As a result, `cudaPackages_13_4.cuda_compat` was a placeholder (`0-unsupported`, no platforms), and `config.enableCudaDriverCompat` silently did nothing on x86_64-linux and sbsa.

The archives are now published under the driver redist (`compute/nvidia-driver/redist/cuda_compat/`), but the driver manifests don't list them. This PR:
- adds a hand-made `nvidia-driver` manifest that only contains `cuda_compat` 615.71.10 (the latest build for CUDA 13.4) for `linux-x86_64` and `linux-sbsa`, in the same format as the old CUDA manifest entries (`cuda_variant`)
- makes `cuda_compat` use it when the CUDA manifest has no `cuda_compat` entry, and pins `meta.license` so it doesn't change with the source
- leaves CUDA ≤ 13.3 unchanged (they still use their CUDA manifest versions)
- documents the new source in `cuda-modules/README.md`

Caveat: the compat driver only works on datacenter GPUs and requires a minimum host driver branch, see [NVIDIA's CUDA compatibility docs](https://docs.nvidia.com/deploy/cuda-compatibility/).

This PR was written with the help of Claude Code (claude-opus-5-5).

cc @nixos/cuda-maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/pull/582479
base-commit: 76f51a8f159707e14820d35e227a79f25f4bab32
