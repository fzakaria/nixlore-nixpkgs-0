From: "zoharbabin" <zoharbabin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] web-researcher-mcp: init at 1.39.0
Date: Sat, 11 Jul 2026 04:13:54 +0000
Message-ID: <540615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540615
X-GitHub-Login: zoharbabin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `web-researcher-mcp` to nixpkgs. This is a Model Context Protocol (MCP)
server that gives AI assistants web search, content extraction, and multi-source
research with verifiable citations.

- Homepage: https://github.com/zoharbabin/web-researcher-mcp
- License: MIT
- Language: Go (pure Go, `CGO_ENABLED=0`, no C deps)
- Binary name: `web-researcher-mcp`

Note: this replaces #540520, which I accidentally force-closed while fixing the
commit (a shallow re-clone dropped the branch's shared history with
`NixOS:master`, and GitHub auto-closes a PR when its head branch no longer
shares history with the base — see my explanation on that thread). Same
branch, now with correct shared history restored.

## Verification

- `nix build` succeeds on x86_64-linux and aarch64-darwin
- `web-researcher-mcp --help` exits 0
- Lens JSON files installed to `$out/share/web-researcher-mcp/lenses/`
- `passthru.updateScript = nix-update-script {}` wired for automated future bumps

## Checklist

- [x] `nix build` succeeds
- [x] Tests pass (browser/network tests skipped — require display + network)
- [x] `passthru.updateScript` set for automated future version bumps
- [x] `meta.mainProgram` set
- [x] `meta.changelog` set
- [x] Uses `buildGoModule` per nixpkgs packaging guidelines
- [x] Placed in `pkgs/by-name/we/web-researcher-mcp/package.nix` per by-name convention
- [x] `zoharbabin` added to `maintainers/maintainer-list.nix`
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) — commit carries an `Assisted-by:` trailer, and I am personally reviewing and responding to this PR myself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540615
base-commit: 4ce4d2c0cf0a955878482bd0895a7be8c39f3d95
