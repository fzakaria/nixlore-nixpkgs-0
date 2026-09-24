From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] comfyui: support darwin
Date: Thu, 24 Sep 2026 13:32:15 +0000
Message-ID: <566509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566509
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream supports Apple Silicon through PyTorch's MPS backend, but the package was restricted to Linux. This follows what upstream's macOS wheels do:

- `comfy-aimdo`: the native offloader is Linux/Windows only. Upstream ships a pure-Python wheel elsewhere, where `init()` reports the OS as unsupported and ComfyUI falls back to its legacy model patcher. Skip the native build outside Linux.
- `comfy-angle`: the macOS wheel bundles ANGLE since there is no EGL on macOS. Link against nixpkgs' `angle` instead of `libGL`.
- `comfyui`: the CUDA overrides don't affect darwin, so the cached torch is used.

Linux derivations are unchanged (same `drvPath` on `x86_64-linux` and `aarch64-linux`), so this causes no Linux rebuilds.

Verified on an M-series Mac: `comfyui --quick-test-for-ci` runs with `Device: mps` and all `comfy_extras` nodes import, including GLSL.

This PR was prepared with Claude Code (Claude Opus 5.5). I reviewed the changes and verified the build and runtime myself.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --tests`
Commit: `6ba24c8a5f2ccf2325a94d242b016cf5bbfc8f0c`

---
### `aarch64-darwin`

  ✅ 1 test built:

- comfyui.tests.withManager

  ✅ 5 packages built:

- comfyui
- python313Packages.comfy-angle
- python314Packages.comfy-aimdo
- python314Packages.comfy-angle
- python313Packages.comfy-aimdo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566509
base-commit: 7110cd7e531493ac84c63866678f03f2e8bd1308
