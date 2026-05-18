From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rocq-mcp: init at 0.2.1-unstable-2026-05-06; python3Packages.pytanque: init at 0.2.2
Date: Mon, 18 May 2026 09:53:00 +0000
Message-ID: <521507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521507
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds two new packages enabling the Rocq MCP toolchain on Nix:

- `python3Packages.pytanque` (0.2.2) — Python client for the Petanque JSON-RPC interface to coq-lsp (https://github.com/LLM4Rocq/pytanque).
- `rocq-mcp` (0.2.1-unstable-2026-05-06) — MCP server for Rocq/Coq proof development built on FastMCP (https://github.com/LLM4Rocq/rocq-mcp). Pinned to `main` since 0.2.1 is unreleased upstream but is the first version requiring `fastmcp >= 3.1` and `psutil`, both now available in nixpkgs.

This was previously blocked on fastmcp 3 landing in nixpkgs; with fastmcp 3.2.3 in tree, both packages now build.

### Things done

- Built `python3Packages.pytanque` and `rocq-mcp` on x86_64-linux.
- Verified the `rocq-mcp` entrypoint launches (FastMCP banner prints).
- Upstream tests for both packages require a running `pet-server`; `doCheck = false` with `pythonImportsCheck` kept as a smoke test.
- [x] Built on platform(s): x86_64-linux
- [ ] For new packages please note label "9.needs: package (maintainer)"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521507
base-commit: cae91756d2efab6e06567b5c357cdff15a4d0339
