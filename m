From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Packages.fastmcp: 3.4.7 -> 4.0.2; python3Packages.fastmcp-tasks: init at 4.0.2; mcp-nixos: 3.0.1 -> 3.1.0
Date: Sat, 05 Sep 2026 04:19:20 +0000
Message-ID: <560102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560102
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the FastMCP stack to MCP protocol revision 2026-07-28 and bumps mcp-nixos to the release that requires it.

Stacked on #556839 (`python3Packages.mcp: 1.29.0 -> 2.1.1`, by @daniel-fahey): its three commits are included here unchanged, with authorship preserved, because FastMCP 4 needs MCP SDK 2 and `mcp-types`. I will rebase once that PR merges. On top of it:

- `python3Packages.mcp`: disable two tests that fail only on Darwin (`test_modern_post_with_deeply_nested_body_is_parse_error_not_a_crash` relies on `json.loads` raising `RecursionError` at 100k nesting, which does not happen on Darwin; the other is a timing-sensitive protocol-era probe). Both pass on x86_64-linux.
- `python3Packages.fastmcp`: 3.4.7 -> 4.0.2. Diff: https://github.com/PrefectHQ/fastmcp/compare/v3.4.7...v4.0.2, changelog: https://github.com/PrefectHQ/fastmcp/releases/tag/v4.0.2. fastmcp-slim now depends on `mcp-types` and, in the `mcp` extra, on `httpx2` and `starlette >= 1.0.1` (CVE-2026-48710) instead of `httpx`; the `server` extra gains `joserfc`; `pydocket` is no longer a direct dependency. The Python 3.14 patch is upstream in 4.0.2 and is dropped. `test_code_mode_monty_call_tool_errors_are_catchable` is disabled because upstream pins `pydantic-monty==0.0.18` and nixpkgs ships 0.0.17.
- `python3Packages.fastmcp-tasks`: init at 4.0.2. The background-task extension was split out of fastmcp-slim in 4.0 into its own distribution in the same source tree (built like fastmcp-slim). fastmcp's `tasks` extra and its test suite use it.
- `mcp-nixos`: 3.0.1 -> 3.1.0. Diff: https://github.com/utensils/mcp-nixos/compare/v3.0.1...v3.1.0, changelog: https://github.com/utensils/mcp-nixos/blob/v3.1.0/RELEASE_NOTES.md. 3.1.0 requires `fastmcp >= 4`; on the current fastmcp 3.4.7 it fails the runtime dependency check. I maintain mcp-nixos upstream.

### Reverse dependencies

fastmcp 3.4.7 pins `mcp<2.0`, so #556839 on its own breaks fastmcp and everything below it; this PR is its companion. All fastmcp dependents in nixpkgs were built on x86_64-linux against the new stack:

- `oterm`, `pdf-mcp`, `python3Packages.vulners`: build unchanged.
- `python3Packages.ha-mcp`: upstream still pins `fastmcp==3.4.7`; the only API it uses that moved is `ToolResult` (`fastmcp.tools.tool` -> `fastmcp.tools.base`), patched in `postPatch`.
- `python3Packages.pylitterbot`: its optional `mcp` extra imports `mcp.server.fastmcp`, which mcp 2 removed. nixpkgs had `fastmcp` as a hard dependency for it; it is dropped and the extra's tests are skipped. The core library, which Home Assistant uses, does not import it.
- `music-assistant`: the `fastmcp_server` provider pins fastmcp 3 upstream. `McpError` -> `MCPError` is patched so the provider imports, but elicitation semantics and the `MCPError` constructor changed, so `tests/providers/fastmcp_server` is skipped until upstream migrates. Everything else in its suite (3269 tests) passes.

### Builds

- x86_64-linux (all of the above, plus `python3Packages.mcp` with its full test suite and `python3Packages.fastmcp` with its full suite: 6987 passed).
- aarch64-darwin: `python3Packages.mcp` (5801 passed with the two Darwin-only tests disabled), `python3Packages.fastmcp` (6987 passed), `mcp-nixos` (430 passed).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560102
base-commit: ee0cccd07bd7a4a6dc85e6163919de3df3fa659e
