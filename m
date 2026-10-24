From: "Kihara777" <Kihara777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blender-mcp: init at 1.0.3
Date: Sat, 24 Oct 2026 05:35:20 +0000
Message-ID: <578177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578177
X-GitHub-Login: Kihara777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What

Adds `blender-mcp`, the Model Context Protocol server published by the Blender
project. An MCP client launches `blender-mcp`; the server then talks to the
bundled add-on over a local TCP socket, letting an assistant inspect and drive a
running Blender instance. The add-on ships with this package under
`$out/share/blender/scripts/addons/`.

## Tests

Upstream's suite runs in the build: **102 passed, 9 skipped**.

One file is skipped on purpose: `tests/test_blender_mcp_with_blender.py` needs a
real `blender` executable on `PATH` plus a headless display backend, so it cannot
run in the build sandbox. The other skips are upstream's own markers.

Two test files are patched in `postPatch`: upstream overwrites `PYTHONPATH` for
its bridge subprocess instead of appending to it, which works inside a venv but
drops the sandbox dependencies. `--replace-fail` is used so an upstream change to
those lines fails the build instead of silently skipping the tests.

## Licensing

GPL-3.0-or-later — stated by the `SPDX-License-Identifier` headers in the sources
and by the add-on's `blender_manifest.toml` (the v1.0.3 tag itself carries no
`LICENSE` file).

## Verification

- `nixpkgs-review` run locally against commit `45fb49c0afa7`: **1 package added, 1 package built**, no failures
- Ran the built binary: `blender-mcp --help` prints its usage
- Built and tested on `x86_64-linux`

## AI assistance disclosure

This contribution was drafted with accessibility assistance from an AI agent and
reviewed by me. The agent — DeepSeek Harness (DeepSeek-V41-Flash) — is named in an
`Assisted-by:` trailer on every commit.

### Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
  - [ ] x86_64-darwin
- Tested, as applicable:
  - [x] `nixpkgs-review` reported `1 package added`, `1 package built`
  - [x] Ran the built binary (`blender-mcp --help`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578177
base-commit: 061cacccaf8cb25ee8ea5f3621d16a3b8153b5fe
