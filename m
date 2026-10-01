From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git-sign-nostr: init at 0.1.0-unstable-2026-10-03
Date: Thu, 01 Oct 2026 20:55:10 +0000
Message-ID: <569176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569176
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces `git-sign-nostr` (the NIP-GS commit and tag signing backend using Nostr secp256k1 keys and BIP-340 Schnorr signatures from [Block's Buzz](https://github.com/block/buzz) ecosystem).

This complements `buzz-cli` (added in #338902 by @sebfried), `buzz-relay` (#569154), `buzz-desktop` (#569165), and `git-credential-nostr` (#569173), aligning with the upstream in-tree Flake contribution in [block/buzz#8047](https://github.com/block/buzz/pull/8047) (RFC [block/buzz#2516](https://github.com/block/buzz/issues/2516)).

### Features & Packaging Details:
- RFC 140 `by-name` layout: `pkgs/by-name/gi/git-sign-nostr/package.nix`.
- Formatted with RFC 166 style (`nixfmt`).
- Linters checked: `deadnix` and `statix` pass with 0 warnings.
- Binary built: `git-sign-nostr`.
- Wrapped with `git` in `PATH` via `makeWrapper` (`git config` invocations at runtime).
- Includes patch resolving upstream issue [block/buzz#6175](https://github.com/block/buzz/issues/6175) to ensure proper BIP-340 curve point validation under `nostr` 0.44 (submitted upstream in [block/buzz#8031](https://github.com/block/buzz/pull/8031)).
- All 56 upstream unit & integration tests pass in `checkPhase` (with `git` in `nativeCheckInputs`).
- Added maintainer `kleinbem` to `maintainers/maintainer-list.nix` in alphabetical order.

### Tested:
- Built on `x86_64-linux` (`nix-build -A git-sign-nostr` succeeded with exit code 0).
- Ran full test suite in Nix build sandbox (`cargo test --package=git-sign-nostr` - 56 tests passed).
- Verified BIP-340 Schnorr signature generation (`git-sign-nostr -bsau <pubkey>`) and verification (`git-sign-nostr --verify <sig> -`) with full GnuPG compatibility emulation (`[GNUPG:] GOODSIG` / `VALIDSIG`).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of `./result/bin/git-sign-nostr`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Cc @sebfried

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569176
base-commit: bfd52ddb620ef63afc854afcb13c460d2f7e9c79
