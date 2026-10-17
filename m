From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixel: 4.1.0 -> 5.1.1
Date: Sat, 17 Oct 2026 20:37:57 +0000
Message-ID: <575389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575389
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nixel to 5.1.1. Compare: https://github.com/kamadorueda/nixel/compare/4.1.0...5.1.1

Upstream changes that affect the package:
- 5.0.0 rewrote the parser as a C++ core with Rust FFI (bindgen + cc). Added `rustPlatform.bindgenHook`.
- The locked bindgen 0.63 does not emit functions declared inside `extern "C" {}` in C++ mode, so `ffi::parse` is missing. A `postPatch` removes that block from `src/types.hh`; the definition in `src/utils.cc` keeps `extern "C"`.
- License changed from AGPL-3.0-only to GPL-3.0-only (`Cargo.toml`, `LICENSES/GPL-3.0-only.txt`).
- The nixpkgs test submodule is gone (test inputs are vendored), so `doCheck = false` is removed. The 39 unit tests, `tests/parse.rs` and `tests/run.rs` pass.
- Description updated to match upstream.

AI disclosure: this change and this description were prepared with Claude Code (Claude Opus 5.5, Claude Sonnet 5.5). I reviewed the diff and the build results before I opened this PR.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575389
base-commit: 3dc09a9999eeb919d4943810c3ed0a8b5b88b5e5
