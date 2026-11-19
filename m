From: "woeter69" <woeter69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/clight: support nested libconfig settings
Date: Thu, 19 Nov 2026 06:41:49 +0000
Message-ID: <590248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590248
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fixed #588808.

The Clight NixOS module previously rejected `monitor_override` configurations containing nested arrays.

This PR replaces the serializer with `pkgs.formats.libconfig`, which supports nested libconfig structures and validates the generated configuration.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Manual testing

* Reproduced the original option-type error on the module.
* Evaluated `monitor_override` containing nested groups and arrays.
* Built the generated Clight configuration; libconfig validation passed.
* Verified that gamma.temp, ac_capture_timeouts, and nested regression points array syntax ([]) is not changed.
* Verified that nullable settings are accepted but excluded from the generated configuration.
* Verified that a user-provided gamma.temp overrides the module default.
* Ran nixfmt --check, Nix syntax parsing, and git diff --check.

All targeted local regression checks passed on x86_64-linux.

## AI Assistance
Assisted-by: ChatGPT (OpenAI GPT-6)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590248
base-commit: 195f0446386a4ac5303617ca7c37656cca4e2104
