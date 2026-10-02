From: "ficaa1" <ficaa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] micko: init at 0.8.0
Date: Fri, 02 Oct 2026 10:10:51 +0000
Message-ID: <569388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569388
X-GitHub-Login: ficaa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [micko](https://github.com/ficaa1/micko), a keyboard-first terminal UI for Argo Workflows, at v0.8.0.

- Builds from tagged source using `buildGoModule` and fixed source/vendor hashes.
- Patches the log-pipe shell to Nix's `runtimeShell`.
- Adds `kubectl` and Linux `xdg-open` to the executable's fallback PATH, preserving user-provided commands.
- Runs the upstream default Go test suite and an installed version check.
- Adds the upstream GitHub account `ficaa1` as package maintainer, without publishing personal contact details.

## Validation

Tested against nixpkgs master at `a2d49f1dac820d179dec5ca7b04ad715fd7d4c9a` on x86_64-linux using nix-portable's Nix runtime with sandboxed builds enabled.

- `nix-build -A micko --cores 4` succeeded, including `go test ./...` and `versionCheckHook`.
- `nix-build lib/tests/maintainers.nix --no-out-link` succeeded.
- Nixpkgs' current `nixfmt` checks passed for both changed files.
- Installed binary reports `micko 0.8.0 (e05032b)`.
- Unknown-profile smoke test returned exit status 1 as expected.
- Offline `--demo --read-only --skin default` rendered in a 120x40 pseudo-terminal and exited cleanly with `q` (exit 0).
- No live cluster, Darwin, ARM, integration-tagged, or E2E tests were performed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [x] Tests in `lib/tests` for maintainer metadata
- [ ] Ran `nixpkgs-review`
- [x] Tested basic functionality of all binary files
- [x] Fits CONTRIBUTING.md, pkgs/README.md, and maintainers/README.md
- [ ] Human contributor review completed before marking ready, per the automation/AI policy

## Automation disclosure

Package definition and this PR description were prepared with Hermes Agent using OpenAI GPT-6.1-sol. Hashes were obtained from real Nix fetch/build output; builds and smoke tests were executed locally. This is a draft pending the human contributor's review and understanding of the changes before it is marked ready, in accordance with Nixpkgs' automation/AI policy. The commits include `Assisted-by:` trailers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569388
base-commit: dab8a58c2822d4bf4f580b909cf38185d4593223
