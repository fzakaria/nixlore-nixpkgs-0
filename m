From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buzz-agent: init at 0.1.0-unstable-2026-10-03
Date: Fri, 02 Oct 2026 00:20:44 +0000
Message-ID: <569247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569247
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces `buzz-agent` (the minimal ACP-compliant autonomous AI agent for [Block's Buzz](https://github.com/block/buzz) workspace).

`buzz-agent` speaks ACP (Agent Client Protocol) over JSON-RPC 2.0 stdio with client applications, talks to tools via MCP (Model Context Protocol), and connects to LLM providers (Anthropic, OpenAI-compatible, OpenRouter, and Databricks).

This completes the full upstream Buzz software suite in Nixpkgs alongside `buzz-cli` (#338902 / #559980 by @sebfried), `buzz-relay` (#569154), `buzz-desktop` (#569165), `git-credential-nostr` (#569173), `git-sign-nostr` (#569176), and `buzz-dev-mcp` (#569182), aligning with the upstream in-tree Flake contribution in [block/buzz#8047](https://github.com/block/buzz/pull/8047) (RFC [block/buzz#2516](https://github.com/block/buzz/issues/2516)).

### Features & Packaging Details:
- RFC 140 `by-name` layout: `pkgs/by-name/bu/buzz-agent/package.nix`.
- Formatted with RFC 166 style (`nixfmt`).
- Linters checked: `deadnix` and `statix` pass with 0 warnings.
- Explicitly builds only the `buzz-agent` production binary (removes test fixture binaries).
- Passes the full test suite (including 52 regression tests and MCP permission boundary tests).
- Reproducible build: remapped build top paths via `preBuild`.
- Added maintainer `kleinbem` to `maintainers/maintainer-list.nix`.

### Tested:
- Built on `x86_64-linux` (`nix-build -A buzz-agent` succeeded with exit code 0).
- Ran all cargo tests during build (`checkPhase` passed 100%).
- Verified binary execution and CLI argument/environment parsing (`./result/bin/buzz-agent --help`).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of `./result/bin/buzz-agent`.
  - [x] Full test suite passed during checkPhase.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Cc @sebfried

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569247
base-commit: 13faaecb52af4652bd1364521aeb363144db2d5e
