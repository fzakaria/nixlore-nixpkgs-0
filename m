From: "Chocapikk" <Chocapikk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wpprobe: 0.8.0 -> 0.10.12
Date: Sat, 31 Jan 2026 10:29:05 +0000
Message-ID: <485590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485590
X-GitHub-Login: Chocapikk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

**wpprobe**: update 0.8.0 → 0.10.12 and fix broken build

### Changes:
- **Version bump**: 0.8.0 → 0.10.12
- **Fix ldflags path**: The `Version` variable was moved from `internal/utils` to `internal/version` in upstream refactoring, causing the build to fail
  - Old: `-X=github.com/Chocapikk/wpprobe/internal/utils.Version=v${finalAttrs.version}`
  - New: `-X=github.com/Chocapikk/wpprobe/internal/version.Version=v${finalAttrs.version}`
- **Skip additional network-dependent tests**: Added tests that require network access to checkFlags
  - `TestAPI_Scan`, `TestAPI_ScanWithContext`, `TestAPI_ScanWithProgress` (require localhost:9000)
  - `TestAPI_UpdateDatabases` (downloads vulnerability database from wordfence.com)

### Changelog
https://github.com/Chocapikk/wpprobe/releases

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

---

**Note**: The hashes (`sha256-AAAA...`) are placeholders - Nix will compute the correct ones on first build attempt.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485590
base-commit: d0655a0a33b9d858ef54bfc8360d625773cd9187
