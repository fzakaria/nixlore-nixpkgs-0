From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ouster-sdk: 1.0.1 -> 2.0.0
Date: Sun, 22 Nov 2026 08:47:24 +0000
Message-ID: <591646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591646
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the SDK, Python bindings, and CLI to [2.0.0](https://github.com/ouster-lidar/ouster-sdk/releases/tag/v2.0.0) and tries to fix the flaky tests and Darwin failures reported on [#583516](https://github.com/NixOS/nixpkgs/pull/583516).

- Count serialized bytes to make bag splits deterministic. [Flaky test report](https://github.com/NixOS/nixpkgs/pull/583516#issuecomment-7070484550)
- Use Apple's `arch` to launch CMake and let sensor tests bind loopback UDP on Darwin. Skip two discovery tests that can collide on the mDNS port. [Darwin build report](https://github.com/NixOS/nixpkgs/pull/583516#issuecomment-6857257032)

I tried to keep the patches small, but upstream build and test issues made that harder than I’d hoped.

Quick visualization check with the [OSF sample](https://github.com/ouster-lidar/ouster-sdk/blob/v1.0.1/tests/osfs/OS-1-128_v2.3.0_1024x10_lb_n3.osf) works as expected.
```sh
nix run .#ouster-cli -- source OS-1-128_v2.3.0_1024x10_lb_n3.osf viz
```
```sh
nix run nixpkgs#nixpkgs-review -- rev HEAD --tests --no-shell --print-result
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --tests`
Commit: `f4f0d3e122998611ea067d1ea03ee9f6e4d68319`

---
### `x86_64-linux`

  ✅ 4 tests built:

- ouster-sdk.tests.consumer
- ouster-cli.tests.version
- python314Packages.ouster-sdk.tests.version
- python313Packages.ouster-sdk.tests.version

  ✅ 4 packages built:

- ouster-sdk
- ouster-cli
- python314Packages.ouster-sdk
- python313Packages.ouster-sdk

---

LMK if you want any tweaks, thanks!

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Tested on platform:
  - [x] x86_64-linux
  - [x] aarch64-darwin
  - [x] aarch64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. Tested `ouster-cli` with OSF playback in `viz`.
  - [x] Ran `nixpkgs-review` on the local PR commit. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591646
base-commit: bfc9d1c05eeb7a34c687f55ed9f0e0847b801c50
