From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atomgit-cli: 0.7.3 -> 0.7.4
Date: Sat, 10 Oct 2026 05:21:18 +0000
Message-ID: <572359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572359
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update `atomgit-cli` from 0.7.3 to 0.7.4 and follow upstream's executable rename from `ag` to `ag-cli` without adding a compatibility alias.

- Update the source and Go dependency hashes.
- Build `cmd/ag-cli`, wrap `bin/ag-cli`, and set `meta.mainProgram = "ag-cli"`.
- Keep the existing full Go test suite and installed-version check enabled.

This fixes the failure that prevented nixpkgs-update from opening the update PR: its update script successfully updated the version and hashes, but the build still targeted the removed `cmd/ag` directory.

- [Upstream release](https://atomgit.com/hust-open-atom-club/atomgit-cli/tags/v0.7.4)
- [Upstream changelog](https://atomgit.com/hust-open-atom-club/atomgit-cli/blob/v0.7.4/CHANGELOG.md)
- [Failed nixpkgs-update run](https://nixpkgs-update-logs.nixos.org/atomgit-cli/2026-10-09.log)

## Verification

- `nix-build --option sandbox true --no-out-link -A atomgit-cli` passed on x86_64-linux, including the upstream Go tests and `versionCheckHook`.
- `nixfmt --check pkgs/by-name/at/atomgit-cli/package.nix` passed.
- `nix run --file . atomgit-cli -- version` correctly selected `ag-cli` and reported v0.7.4.
- Ran the installed `ag-cli` with a temporary HOME: `version`, `--help`, `schema pr create`, `doctor --json`, and `api ... --dry-run` passed without credentials or network requests.
- With an explicitly fake local credential fixture in a temporary HOME, `ag-cli auth setup-git` installed the renamed helper. The external PATH was empty, exercising the packaged Git wrapper dependency. No real credentials or user Git configuration were used.
- Confirmed the output contains `bin/ag-cli` and no legacy `bin/ag`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in `nixos/tests`.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the automation/AI policy: full human self-review is pending; this PR is intentionally a draft.

## Automation disclosure

Assisted-by: oh my pi (gpt-6-luna)

Verification used Nix's sandboxed build, the upstream Go test suite, `versionCheckHook`, `nixfmt`, and an ephemeral Python subprocess smoke harness running the actual installed binary. This draft requires human review before being marked ready for merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572359
base-commit: 887320bf03d938163e76e425fed6e1553e9aac76
