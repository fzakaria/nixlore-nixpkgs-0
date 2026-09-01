From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bilihud: init at 0.7.1
Date: Tue, 01 Sep 2026 07:20:18 +0000
Message-ID: <558704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds BiliHUD 0.7.1, a Bilibili live-stream danmaku overlay for fullscreen games on Linux.

Upstream: https://github.com/locez/bilihud

The package fetches the bundled blivedm submodule, builds the native Wayland Layer Shell bridge, wraps the Qt and PipeWire runtime, and installs the desktop entry and icon. Updates go through `nix-update` via `passthru.updateScript`.

Testing:
- Built and used successfully on x86_64-linux physical hardware.
- Built and used successfully on aarch64-linux virtual machine.
- Verified the v0.7.1 source and submodule hash and Linux package evaluation.
- Verified Python imports, bundled blivedm availability, native bridge loading, desktop entry validation, and `bilihud --help`.
- 0.7.1 rebuilt on aarch64-linux: the package build and its `installCheckPhase` pass.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation disclosure

This contribution was assisted by OpenAI Codex (GPT-5) for packaging implementation and review. I manually reviewed the changes and verified the package on x86_64-linux physical hardware and an aarch64-linux virtual machine.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558704
base-commit: b1b875982b17dabde9b4a37f3e229e74913e6db3
