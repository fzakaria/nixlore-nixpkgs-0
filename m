From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] android-studio: add aarch64-darwin support
Date: Sun, 19 Jul 2026 01:34:52 +0000
Message-ID: <543384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543384
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add native `aarch64-darwin` support to all Android Studio channels using Google's official Apple Silicon DMGs.

The Darwin implementation:

- installs the upstream, signed Android Studio application without modifying it;
- provides a small ad-hoc-signed launcher application so Finder launches inherit the packaged Android SDK environment;
- preserves the existing `.unwrapped`, `.full`, `.withSdk`, and `.sdk` interfaces;
- keeps the existing Linux FHS implementation unchanged; and
- updates both Linux and Apple Silicon sources atomically in `update.sh`.

This intentionally does not add `x86_64-darwin` support.

Related: #303968, #75603, and #328137.

## Things done

- Built all four channels (`stable`, `beta`, `canary`, and `dev`) on `aarch64-darwin`.
- Tested command-line and Finder launches on macOS.
- Verified the upstream application and generated launcher signatures.
- Built and launched a synthetic `.withSdk` package to verify SDK environment propagation.
- Ran the updater twice: the first run updated both platform sources and hashes, and the second was idempotent.
- Evaluated all four channels for both `aarch64-darwin` and `x86_64-linux`.
- Ran `nixfmt --check`, `bash -n`, `shellcheck`, and `git diff --check`.

AI disclosure: Implementation and this pull request description were assisted by OpenAI Codex (GPT-5), then manually reviewed and validated.

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this PR. All affected Darwin variants were instead built directly because this is a new platform implementation.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md), and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543384
base-commit: 34ddcf210f7d1146901e40147d0c8b43cb308cb8
