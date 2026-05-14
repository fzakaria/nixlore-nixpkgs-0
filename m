From: "ozwaldorf" <ozwaldorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lutgen: 1.0.1 -> 1.1.1
Date: Thu, 14 May 2026 19:35:14 +0000
Message-ID: <520179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520179
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Lutgen CLI v1.1.1

### New default algorithm: Gaussian Blur

`--gaussian-blur` / `-B` replaces Gaussian RBF as the default. It builds a nearest-neighbor LUT then applies a separable Gaussian blur on OKLab color values, producing results mathematically equivalent to gaussian sampling but significantly faster. The single radius parameter is unaffected by palette size (only by LUT level).

### Help text improvements

- Arguments grouped by algorithm for clarity
- Custom usage lines per algorithm avoid confusing flag combinations
- Alternative algorithm flags now appear in shell completions

### Fixes

- Corrected hex color regex in `patch` subcommand; 6-digit hex colors were being mangled to only the last 3 characters

### Bundled palettes:

- Added Evergarden palettes (fall, spring, summer, winter)
- Updated Evergarden palettes with newest colors

---

**Full Changelog**: https://github.com/ozwaldorf/lutgen-rs/compare/lutgen-v1.0.1...lutgen-v1.1.1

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520179
base-commit: d5c537d4182bf128ef9478efcb8004e2675a4199
