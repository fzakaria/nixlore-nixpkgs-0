From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 31 Mar 2026 08:55:28 +0000
Message-ID: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Adds the full Gazebo Jetty robotics simulator stack:
- Add 14 new packages for the [Gazebo](https://gazebosim.org/) robotics simulator ecosystem:
  - gz-sim
  - gz-common
  - gz-fuel-tools
  - gz-gui
  - gz-math
  - gz-msgs
  - gz-physics
  - gz-plugin
  - gz-rendering
  - gz-sensors
  - gz-tools
  - gz-transport
  - sdformat
- Update gz-cmake 5.0.0 → 5.1.0
- Update gz-utils (make consistent with other Gazebo packages)

Depends on:
- [ ] #501287 (for gz-rendering)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## Test plan
- [x] `nix-build -A gz-sim` builds full dependency tree on x86_64-linux, aarch64-linux, aarch64-darwin
- [x] `nix-build -A <pkg>.passthru.tests.pkg-config` for each library package
- [x] Run `nixpkgs-review`
- [x] Run `gz sim` CLI tool with GUI and headless rendering with various world files  on x86_64-linux, aarch64-linux, aarch64-darwin
- [x] Use the C++ API to launch gazebo server and GUI with various world files on x86_64-linux, aarch64-linux, aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505237
base-commit: 83baa7036bf4246cc9106dc3644827d6891311f0
