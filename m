From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Thu, 16 Jul 2026 16:53:30 +0000
Message-ID: <542647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two new packages enabling the Rocq MCP toolchain, plus the `coq-lsp` change they depend on:

- `python3Packages.pytanque` (0.2.2): Python client for the Petanque JSON-RPC interface to coq-lsp. Upstream: https://github.com/LLM4Rocq/pytanque
- `rocq-mcp` (0.3.1-unstable-2026-07-21): MCP (Model Context Protocol) server for Rocq/Coq proof development, built on FastMCP. Upstream: https://github.com/LLM4Rocq/rocq-mcp

`rocq-mcp` is pinned to `main` at `5a6afcd`. Upstream self-versions this as `0.3.1` in `pyproject.toml` but has not yet cut a git tag for the 0.3.x series (the newest tag is `0.2.0`), so it is packaged as an `unstable` snapshot per the nixpkgs convention. It requires `fastmcp >= 3.1` and `psutil`, both available in nixpkgs.

Both packages run their upstream test suites in the sandbox rather than disabling them: `rocq-mcp` reports 1187 passed / 0 skipped, and `pytanque` runs its stdio tests against a real `pet`.

## Review follow-ups

- **The suggested `fetchpatch2` for [LLM4Rocq/rocq-mcp#32](https://github.com/LLM4Rocq/rocq-mcp/pull/32) is no longer needed.** That PR has since merged upstream, and `src.rev` is now pinned to the merge commit (`5a6afcd`) itself, so the fix is already in the source. This also resolves @SuperSandro2000's point that an unmerged upstream PR would have to be vendored.
- **`MINIF2F_WORKSPACE` is wired to a pinned `miniF2F-rocq` checkout**, so `TestMiniF2FSample` is no longer skipped for want of a workspace.
- Rebased onto current `master`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## Disclosure

Per the [automation/AI policy]: the package derivations were prepared with assistance from Claude Code (Claude Opus 4.8, and Claude Opus 5). I always review everything I submit. I reviewed the packaging and build-tested it myself before opening this PR, and I'm accountable for the contribution. Commits carry an `Assisted-by:` trailer accordingly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542647
base-commit: 289c2a24175f41ca4c58a27dbf36988b99221240
