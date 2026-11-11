From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chrome-devtools-mcp: init at 1.13.0
Date: Wed, 11 Nov 2026 16:21:30 +0000
Message-ID: <586799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586799
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# chrome-devtools-mcp: init at 1.13.0

## Summary

- Adds `chrome-devtools-mcp`, the official MCP server maintained by the Chrome DevTools team (55k+ GitHub stars, frequent releases).
- It lets AI agents and other MCP clients drive a real Chrome instance through DevTools APIs: take screenshots, click, fill forms, evaluate JavaScript, capture network traces and performance data, and emulate devices.
- It is one of the most widely used MCP servers (used from Claude Code, Cursor, VS Code, Gemini CLI, ...) for letting AI agents drive a real browser, and is currently typically run via `npx -y chrome-devtools-mcp@latest`, which hits the network on every cold start.

## Packaging notes

Upstream builds via Chromium's `gn`/`ninja` toolchain and syncs dependencies with `git submodule` + `gclient`, which cannot run in the nix sandbox. The npm tarball is the official release artifact (release-please flow) and ships a fully bundled output with **zero runtime dependencies**, so it is installed directly — the same approach as [`context-mode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/context-mode/package.nix).

- Both upstream bin entries are wrapped: `chrome-devtools-mcp` (MCP server, stdio) and `chrome-devtools` (CLI/daemon).
- The bundled `skills/` directory (7 agent skills) is installed via the `installAgentSkills` hook.
- `CHROME_DEVTOOLS_MCP_NO_UPDATE_CHECKS=1` disables the upstream update nag, which only tells nix users to update via npm.
- At runtime it needs a Chrome binary (Google Chrome or Chrome for Testing; found via puppeteer-style channel resolution — `--channel` selects the flavor, `--executablePath` points to a custom binary). Plain Chromium usually works but is unsupported upstream.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`chrome-devtools-mcp --version` → `1.13.0`, `chrome-devtools --version` → `1.13.0`, MCP stdio `initialize` handshake over stdin answered with a well-formed JSON-RPC response; full browser automation not exercised in the sandbox)

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

## AI disclosure

This contribution was prepared with assistance from opencode (GLM glm-5.3): initial package skeleton, hash prefetching, and drafting of this description. The result was manually reviewed, built with `nix-build` against nixpkgs master, and smoke-tested by the submitter, who is the declared maintainer and takes responsibility for it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586799
base-commit: 1a317e2ef31c64ce82f876716533407bd2e7c518
