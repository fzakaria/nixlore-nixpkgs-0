From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hawkeye: 6.5.1 -> 7.3.0
Date: Wed, 11 Nov 2026 05:03:27 +0000
Message-ID: <586559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586559
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #586261
Fix: https://nixpkgs-update-logs.nixos.org/hawkeye/2026-11-06.log

Changelog: https://github.com/fast/hawkeye/blob/v7.3.0/CHANGELOG.md
Diff: https://github.com/fast/hawkeye/compare/v6.5.1...v7.3.0
Migration guide: https://github.com/fast/hawkeye/blob/v7.3.0/MIGRATE.md

- Update `hawkeye` from 6.5.1 to 7.3.0 (note: 7.0.0 reworked the configuration schema to snake-case and consolidated into a single `hawkeye` crate).
- Pass `--package=hawkeye` to `cargoBuildFlags` / `cargoTestFlags` to skip the internal `xtask` workspace crate, add `gitMinimal` to `nativeCheckInputs` for integration tests, and set `logLevel = "warn"` because `buildRustPackage`'s default `RUST_LOG=""` suppresses `logforth` warnings asserted by the test suite.
- Switch to `rustPlatform`, drop unused `pkg-config`, add `versionCheckHook`, and update `meta.description` / `meta.changelog`.

Assisted-by: Crush (copilot/gemini-4-carbon)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586559
base-commit: 8c9852de0834ee201b5723da4c5fe0bd5bc0afe9
