From: "zeusec" <zeusec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-container-toolkit: 1.18.2 -> 1.19.1
Date: Tue, 23 Jun 2026 12:56:52 +0000
Message-ID: <534577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534577
X-GitHub-Login: zeusec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `nvidia-container-toolkit` 1.18.2 -> 1.19.1.

Changelogs: [v1.19.1](https://github.com/NVIDIA/nvidia-container-toolkit/releases/tag/v1.19.1), [v1.19.0](https://github.com/NVIDIA/nvidia-container-toolkit/releases/tag/v1.19.0). 1.19.0 is a feature release (IGX 2.0 Thor, CUDA forward-compat on Tegra/Orin, new device-access modes, read-only rootfs); 1.19.1 is bugfixes. No breaking changes for the package.

The carried `0001-Add-dlopen-discoverer.patch` is rebased: 1.19.x made the `lookup` package public (`internal/lookup` -> `pkg/lookup`) and reworked its locator factory, so `NewDlopenLocator` is reconstructed against the new `Factory` API. `postPatch` is retargeted from the removed `internal/config/config.go` to `api/config/v1/config.go`.

The dlopen locator isn't upstream... NVIDIA added an equivalent (NVIDIA/nvidia-container-toolkit#1646) then reverted it (NVIDIA/nvidia-container-toolkit#1676) due to a cgo crash in their go-nvml implementation; tracked in NVIDIA/nvidia-container-toolkit#1677. This is the independent raw-cgo locator nixpkgs has carried since 2024 (rebased from @jmbaur's original). Supersedes #499306.

I deployed to a real **Jetson Orin Nano (JetPack 6)**: `nvidia-ctk` reports `1.19.1`, the CDI generator runs clean, and `nvidia-smi` works inside a stock `ubuntu:22.04` container (`GPU 0: Orin`, CUDA 12.6), with a healthy generated CDI spec.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

cc @cpcloud @christoph-heiss

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

### `x86_64-linux`

  ✅ 7 packages built:

- apptainer
- apptainer-overriden-nixos
- nvidia-container-toolkit (nvidiaCtkPackages.nvidia-container-toolkit-docker)
- nvidia-docker
- singularity
- singularity-overriden-nixos
- udocker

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
GitHub: https://github.com/NixOS/nixpkgs/pull/534577
base-commit: e051f70d7a7f0ffdb12d0b4171a90f54cdba08a4
