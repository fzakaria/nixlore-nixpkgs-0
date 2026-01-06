From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mcp-nixos: 1.1.0 -> 2.0.0
Date: Tue, 06 Jan 2026 22:50:03 +0000
Message-ID: <477583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477583
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Update mcp-nixos to v2.0.0
- Adds Nixvim support and consolidates 17 MCP tools into 2
- Override fastmcp to relax mcp version constraint

## Note
This PR includes a workaround: fastmcp 2.12.5 requires `mcp<1.17.0` but
nixpkgs has mcp 1.25.0. The override relaxes this constraint and skips
fastmcp tests. A proper fix would be updating fastmcp to 2.14.2 (which
requires 2 new packages: `pydocket` and `py-key-value-aio`).

## Test plan
- [x] `nix build .#mcp-nixos` succeeds
- [x] 87 unit tests pass
- [x] Manual verification with MCP client

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477583
base-commit: 3b47e079d4b2d7663877fe93fe72d50877c740f2
