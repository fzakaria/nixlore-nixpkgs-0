From: "silvestre" <silvestre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ginkgo: 2.28.1 -> 2.32.1
Date: Wed, 19 Aug 2026 15:33:45 +0000
Message-ID: <554343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554343
X-GitHub-Login: silvestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates ginkgo 2.28.1 → 2.32.1.

Also drops the Go 1.26 `ArtifactDir()` compatibility patch: it backported [onsi/ginkgo#1648](https://github.com/onsi/ginkgo/pull/1648), which was merged upstream and ships in 2.28.2 onwards, so the patch no longer applies on top of the new source.

Changelog: https://github.com/onsi/ginkgo/blob/master/CHANGELOG.md

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-darwin
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [ ] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)
  - [x] and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) (`passthru.tests.version`)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Automation/AI disclosure

This change was prepared with the assistance of Claude Code (model `claude-opus-4-8`): version bump, hash updates, and identifying the now-redundant patch. All edits were reviewed and verified by me (`nix build` + `nixpkgs-review rev HEAD`, both passing on aarch64-darwin).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554343
base-commit: 20f6bb8b30e79e6c419bd69c4c3c714b06d00dab
