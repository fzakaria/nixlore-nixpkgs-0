From: "zeusec" <zeusec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-container-toolkit: find the driver's graphics configs
Date: Wed, 08 Jul 2026 14:44:27 +0000
Message-ID: <539636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636
X-GitHub-Login: zeusec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes graphics inside GPU containers.

`nvidia-ctk` already mounts the driver's EGL vendor and Vulkan ICD manifests into containers, but it only looks for them in `/etc` and `/usr/share` on the host. On NixOS they live in the driver's store path, so they were never found. `vulkaninfo` prints "Found no drivers!" and anything GL or Vulkan falls back to software.

This passes the driver's `share` directory as `--config-search-path`. `/etc` stays in the list because the flag replaces the defaults. Earlier revisions of this PR added the mounts in the module instead.

Tested with nvidia-ctk 1.20.1 on my 3080: the generated spec picks up `10_nvidia.json`, `nvidia_icd.json` and `nvidia_layers.json`, and a stock Ubuntu container laid out that way sees the GPU in `vulkaninfo` and `eglinfo`. I generated the spec on a non-NixOS host against the Nix-built driver, so a check on a real NixOS box would be welcome. `nixosTests.nvidia-container-toolkit` passes, but it uses a dummy `nvidia-ctk` and doesn't cover this.

Only NVML discovery uses this lookup, so csv (Jetson) and WSL setups are unaffected.

Resolves #529876

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

cc @cpcloud @christoph-heiss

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539636
base-commit: 431d3ecd4c92fe673e306f0c03ada6d7c4c65f65
