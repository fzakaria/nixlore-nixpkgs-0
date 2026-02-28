From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] dwarfs: 0.12.4 -> 0.14.0
Date: Sat, 28 Feb 2026 16:03:29 +0000
Message-ID: <495245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495245
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update DwarFS from 0.12.4 to 0.14.0.

- Resolves build failure tracked in https://github.com/NixOS/nixpkgs/issues/494561 (`boost_system` lookup failure with Boost 1.89 on `dwarfs` 0.12.4).

- Root-cause context from upstream:
  - https://github.com/mhx/dwarfs/issues/288
  - https://github.com/facebook/folly/issues/2489
- Upstream release notes indicate the relevant fix in v0.14.0:
  - https://github.com/mhx/dwarfs/releases/tag/v0.14.0

## Summary
- bump `dwarfs` from `0.12.4` to `0.14.0`
- update source hash for submodules
- remove `howard-hinnant-date` from inputs (upstream v0.14.0 removed hard dependency)
- align license metadata to `gpl3Plus` (upstream sources use `GPL-3.0-or-later` in v0.14.0)
- update sandbox test filtering for new FUSE/xattr-sensitive tests in 0.14.0
- set `-DCMAKE_INSTALL_SBINDIR=sbin` and `dontMoveSbin = true` to keep `mount.dwarfs` symlink valid in nix fixup/noBrokenSymlinks

## Changelog review
- reviewed v0.13.0: https://github.com/mhx/dwarfs/releases/tag/v0.13.0
- reviewed v0.14.0: https://github.com/mhx/dwarfs/releases/tag/v0.14.0

## Validation
- `nix-build -A dwarfs` (pass)
- `./result/bin/{dwarfs,mkdwarfs,dwarfsextract,dwarfsck} --help` (pass)
- `nixpkgs-review rev HEAD` (pass, built: `dwarfs`, `gearlever`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/495245
base-commit: fd8254d65372456f9569faadef308632ac066438
