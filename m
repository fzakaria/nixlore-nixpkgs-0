From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] renode-bin: 1.17.0 -> 1.17.1
Date: Thu, 26 Nov 2026 11:20:57 +0000
Message-ID: <593577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593577
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #593430.

Changelog: https://github.com/renode/renode/releases/tag/v1.17.1

.NET 8 is end of life. Renode 1.17.1 targets `net10.0` (its `Renode.runtimeconfig.json` has `"tfm": "net10.0"`), so the wrapper now puts `dotnetCorePackages.runtime_10_0` on `PATH`. The update also adds `docutils`, which upstream now lists in `tests/requirements.txt` for `.robot.rst` support. Upstream also added `pybgapi`, but only the SiLabs BLE NCP tests use it and nixpkgs does not package it.

`renode-bin` did not build on master before this change: the robotframework 6.1 override fails its `test_with_detached_io_buffer` unit test on the current Python 3.14. Renode 1.17.1 still pins `robotframework==6.1`, so the first commit backports the upstream fix (robotframework/robotframework@ca249542582f2b5d69a409e32bc7e11967ff7237).

The source-built `renode` package already uses .NET 10. No change for it.

Tests (x86_64-linux):

- `renode --version` reports `build: 1.17.1+20261123gite91f8232b` and `runtime: .NET 10.0.15`.
- `renode-test` runs a small robot suite (boot STM32F4, wait for a UART line) and it passes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the investigation, wrote the change, and drafted this description. Each commit has an `Assisted-by:` trailer.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/593577
base-commit: e6cfebdc1fe039c1d272aae04e62affee6d9c742
