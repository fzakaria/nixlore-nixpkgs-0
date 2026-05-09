From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apftool-rs: 0-unstable-2024-01-05 -> 1.2.3
Date: Sat, 09 May 2026 20:02:36 +0000
Message-ID: <518486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518486
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes Hydra build failure for `apftool-rs` on `aarch64-linux`.

The previous pin (`0-unstable-2024-01-05`) contained Rust source that hardcoded `as *const i8` casts when calling `CStr::from_ptr`. On `aarch64-linux`, `c_char` is `u8` (unsigned), so the casts produce `E0308: mismatched types` and the build fails. On `x86_64-linux` and Darwin, `c_char` happens to be `i8`, masking the bug.

Upstream fixed this in [PR #2](https://github.com/suyulin/apftool-rs/pull/2) (released in `v1.0.0`) by switching the casts to `*const c_char`. This PR bumps to the latest tagged release `v1.2.3` which includes the fix.


### ZHF

Part of the ZHF campaign — see #516381.

Hydra failure: https://hydra.nixos.org/build/326779525

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For new packages: please double-check the [licensing details](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)
- [x] Tested compilation of all packages that depend on this change. N/A — leaf package.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`): `./result/bin/afptool-rs --help` runs cleanly.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518486
base-commit: 798d868d57d7ca8c04c0d52ef017b4b74b24cd0d
