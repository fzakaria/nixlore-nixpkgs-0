From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] groff: fix cross-compiling error
Date: Sat, 25 Apr 2026 20:23:39 +0000
Message-ID: <513451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513451
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `groff` when cross-compiling by ensuring build-time tools use the native `groff` from `buildPackages.groff` instead of trying to execute a target-built binary.
The cross-build `GROFF_BIN_PATH` now includes both the main and `perl` outputs of native groff, so helper programs can be found during the build. For cross compilation, the generated Makefile is also patched so `pdfmom` uses `GROFFBIN` instead of `test-groff`, avoiding execution of the target `groff` on the build platform.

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
  - [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513451
base-commit: bc0d297a87c5245f2c076cfba06afad1dec85898
