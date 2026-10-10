From: "Kihara777" <Kihara777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] blender-mcp: init at 1.0.3
Date: Sat, 10 Oct 2026 05:28:50 +0000
Message-ID: <572360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572360
X-GitHub-Login: Kihara777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds blender-mcp, the Model Context Protocol server for Blender developed by
Blender Lab. It is the server half of a two-part design: an MCP client launches
`blender-mcp` over stdio, and the server talks to a Blender add-on over a local
TCP socket so an LLM can inspect and drive a running Blender instance. The
add-on is installed by this package under `share/blender/scripts/addons/`, so
both halves come from one install.

At v1.0.3 the repository carries no LICENSE file. The licence is nevertheless
unambiguous: every source file carries `# SPDX-License-Identifier:
GPL-3.0-or-later`, and the add-on's `blender_manifest.toml` declares
`SPDX:GPL-3.0-or-later`. Upstream confirmed this in
https://projects.blender.org/lab/blender_mcp/issues/59 and added a LICENSE
file to `main` in commit `dbbf836ad` (2026-09-29, after the v1.0.3 tag).

### Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `blender-mcp` was started and answered a JSON-RPC `initialize` request over
    stdio, reporting `serverInfo.name = "blender-mcp"` and offering prompts,
    resources and tools capabilities.
- [x] Runs the upstream test suite: 102 passed, 9 skipped.
  - `tests/test_blender_mcp_with_blender.py` is disabled: it needs a real
    Blender editor instance (`FileNotFoundError: 'blender'`), which a build
    sandbox cannot provide. The remaining tests do run, and they spawn the
    server as a subprocess and query it over MCP, so they cover this package's
    actual protocol surface.
  - The package patches two test helpers that assign `PYTHONPATH` rather than
    appending to it. Inside a virtualenv that is harmless, but outside one it
    discards every dependency, which makes the server subprocess fail to start.
    Reverting the patch brings back 15 test failures plus 117 `McpError` lines
    in the log, so it is load-bearing rather than cosmetic. I am happy to send
    it upstream instead if you prefer, so this package can drop the patch.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

### AI disclosure

This contribution was prepared with the assistance of an LLM-based tool:
DeepSeek Harness running `deepseek-flash`, disclosed as an `Assisted-by:`
trailer on each commit. The package expression and the tests described above
were produced with that assistance.

Every claim in this description was checked by running it rather than by
inspection: the build, the `initialize` handshake, and the upstream suite
results are all reproducible from the package definition in this PR. I am the
person responsible for this contribution in the sense of the automation/AI
policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572360
base-commit: 887320bf03d938163e76e425fed6e1553e9aac76
