From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Tue, 05 May 2026 21:42:52 +0000
Message-ID: <517036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds `buildGithubBinary`, a generic builder for prebuilt-binary packages distributed as multi-platform GitHub release assets, under `pkgs/build-support/github-binary/`. This pattern is pretty common, and I intend to upstream a few more packages using it.
- Adds `fakecloud` 0.13.3 (free, open-source AWS emulator / LocalStack alternative) as the first consumer.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests` (`testers.testVersion` against `fakecloud --version`).
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files (`fakecloud --version` reports `fakecloud 0.13.3`).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

## Verification

- `nix-build -A fakecloud` succeeds on aarch64-darwin.
- `nix-build -A fakecloud.tests.version` passes.
- `nix-instantiate --eval` succeeds for all four declared platforms.
- `nixfmt --check` clean on all changed files.
- `passthru.updateScript` runs end-to-end (no-ops since 0.13.3 is current).

🤖 Built with assistance of [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517036
base-commit: 12e5fe32b4109066e18e31a1f03b052dbe883024
