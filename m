From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv: deprecate is* aliases in favor of hostPlatform.is*
Date: Sat, 09 May 2026 14:41:11 +0000
Message-ID: <518407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518407
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored by claude code

The `stdenv.is{Linux,Darwin,Aarch64,x86_64,...}` shorthands hide the platform distinction and are unfit for cross-compilation. PR #511765 mechanically migrates the remaining call sites to `stdenv.hostPlatform.is*`; this PR deprecates the aliases so the next round of drift gets surfaced at evaluation time.

- Each access to `stdenv.is*` now prints `stdenv.isFoo is deprecated, use stdenv.hostPlatform.isFoo instead` via `lib.warn`.

Mentioned by @siraben in https://github.com/NixOS/nixpkgs/pull/511765#issuecomment-4399886847; the original treewide #341407 also called out that "further replacements can be done in the PR where the warnings are added."

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518407
base-commit: d2da9719fb96ea8e6a45d4a33c40939444f24f43
