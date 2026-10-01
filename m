From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git-credential-nostr: init at 0.1.0-unstable-2026-10-03
Date: Thu, 01 Oct 2026 20:47:24 +0000
Message-ID: <569173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569173
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces `git-credential-nostr` (the Git credential helper producing NIP-98 authentication headers for Nostr git repositories from [Block's Buzz](https://github.com/block/buzz) ecosystem).

This complements `buzz-cli` (added in #338902 by @sebfried), `buzz-relay` (#569154), and `buzz-desktop` (#569165), aligning with the upstream in-tree Flake contribution in [block/buzz#8047](https://github.com/block/buzz/pull/8047) (RFC [block/buzz#2516](https://github.com/block/buzz/issues/2516)).

### Features & Packaging Details:
- RFC 140 `by-name` layout: `pkgs/by-name/gi/git-credential-nostr/package.nix`.
- Formatted with RFC 166 style (`nixfmt`).
- Linters checked: `deadnix` and `statix` pass with 0 warnings.
- Binary built: `git-credential-nostr`.
- Wrapped with `git` in `PATH` via `makeWrapper` (`git config` invocations at runtime).
- All 8 upstream integration tests pass in `checkPhase` (with `git` in `nativeCheckInputs`).
- Added maintainer `kleinbem` to `maintainers/maintainer-list.nix` in alphabetical order.

### Tested:
- Built on `x86_64-linux` (`nix-build -A git-credential-nostr` succeeded with exit code 0).
- Ran full test suite in Nix build sandbox (`cargo test --package=git-credential-nostr` - 8 tests passed).
- Tested Git credential helper protocol via stdin/stdout: verified signed NIP-98 (kind:27235) HTTP Authorization bearer token generation for relay git endpoints.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of `./result/bin/git-credential-nostr`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Cc @sebfried

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569173
base-commit: bfd52ddb620ef63afc854afcb13c460d2f7e9c79
