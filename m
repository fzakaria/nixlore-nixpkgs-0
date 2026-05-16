From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mailspring: build from source, 1.21.1 -> 1.22.0
Date: Sat, 16 May 2026 23:16:29 +0000
Message-ID: <521117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521117
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/282748

---

Changelog for `mailspring`:
https://github.com/Foundry376/Mailspring/releases/tag/1.22.0

Refactored `mailspring` to build entirely from source, moving it away from building using the binary releases.

The package is made of five derivations, as mailspring has an Electron frontend and a C/C++ mail sync engine. Because the sync engine relies on two custom, heavily modified upstream libraries, they are built directly from source from Mailspring-Sync's `Vendor` directory

A breakdown of the five derivations:

* `mailspring-libetpan`: The vendored C library used for low-level mail protocol handling.
* `mailspring-mailcore2`: The vendored C++ library providing the asynchronous email framework.
* `mailspring-sync`: The  C++ synchronization engine (mailsync) which is compiled against the vendored libraries.
* `mailspring-app`: A derivation which caches the `app/` node modules.
* `mailspring`: The main derivation that builds the root Node.js package and bundles the application with Electron.

Support for darwin is currently quick hacky, as upstream relies entirely on xcode to compile for apple. This means that I've had to tweak lots of legacy build scripts to get `mailsync` to build on darwin.

Feel free to scrutinize as you see fit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521117
base-commit: 352426357cd8843ab221b585a2bf6720d4a9bb74
