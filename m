From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buzz-dev-mcp: init at 0.1.0-unstable-2026-10-03
Date: Thu, 01 Oct 2026 21:16:29 +0000
Message-ID: <569182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569182
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces `buzz-dev-mcp` (the Model Context Protocol / MCP server for AI coding agents and developers working in [Block's Buzz](https://github.com/block/buzz) ecosystem).

This complements `buzz-cli` (added in #338902 by @sebfried), `buzz-relay` (#569154), `buzz-desktop` (#569165), `git-credential-nostr` (#569173), and `git-sign-nostr` (#569176), aligning with the upstream in-tree Flake contribution in [block/buzz#8047](https://github.com/block/buzz/pull/8047) (RFC [block/buzz#2516](https://github.com/block/buzz/issues/2516)).

### Features & Packaging Details:
- RFC 140 `by-name` layout: `pkgs/by-name/bu/buzz-dev-mcp/package.nix`.
- Formatted with RFC 166 style (`nixfmt`).
- Linters checked: `deadnix` and `statix` pass with 0 warnings.
- Binary built: `buzz-dev-mcp`.
- Wrapped with `bash`, `git`, and `ripgrep` in `PATH` via `makeWrapper` (used by MCP tools for subprocess execution and fast regex indexing).
- Includes patch resolving upstream issue [block/buzz#6175](https://github.com/block/buzz/issues/6175) via `git-sign-nostr` workspace dependency (submitted upstream in [block/buzz#8031](https://github.com/block/buzz/pull/8031)).
- All 100 upstream unit and integration tests pass cleanly in `checkPhase` (with hermetic `$HOME` provisioning in `preCheck`; upstream test fix submitted in [block/buzz#8035](https://github.com/block/buzz/pull/8035)).
- Added maintainer `kleinbem` to `maintainers/maintainer-list.nix` in alphabetical order.

### Tested:
- Built on `x86_64-linux` (`nix-build -A buzz-dev-mcp` succeeded with exit code 0).
- Ran full test suite in Nix build sandbox (`cargo test --package=buzz-dev-mcp` - 100 tests passed).
- Tested JSON-RPC `initialize` request and MCP tool calls (`read_file`, `shell`, `str_replace`, `todo`, `view_image`) over stdio.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of `./result/bin/buzz-dev-mcp`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Cc @sebfried

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569182
base-commit: bfd52ddb620ef63afc854afcb13c460d2f7e9c79
