From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] whatcable: init at 1.1.9
Date: Tue, 14 Jul 2026 15:46:29 +0000
Message-ID: <541847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541847
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds WhatCable 1.1.9, the original macOS menu-bar app for inspecting USB-C cable, charger, and device capabilities. The existing GNOME extension package remains unchanged.

Packaging details:

- installs the signed upstream `WhatCable.app` release under `$out/Applications`
- exposes the bundled helper as `$out/bin/whatcable`
- preserves the Developer ID signatures and widget entitlements by disabling fixup
- checks `CFBundleShortVersionString` statically with PlistBuddy, avoiding execution during the build
- provides a `nix-update` update script

Validation performed on `aarch64-darwin`:

- formatted and evaluated the package
- built the package; `versionCheckHook` reported `1.1.9`
- ran the CLI with `--version`, `--help`, and `--json`
- verified the app and bundled helper with `codesign --verify --deep --strict`
- launched the app and completed its menu-bar onboarding
- ran the update script; version and hash remained current

Automation disclosure: the package expression and this pull request summary were prepared with OpenAI Codex (GPT-5) but reviewed by me.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541847
base-commit: 66eee7c023da8c36a0a70e19b5b5d25fcc7b7a5b
