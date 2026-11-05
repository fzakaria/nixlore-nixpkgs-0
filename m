From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] python3Packages.mcp: use mcp_1 on incompatible dependents
Date: Thu, 05 Nov 2026 03:09:33 +0000
Message-ID: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes packages broken by #575004, overriding mcp with mcp_1 in their Python scope. Some packages are marked as broken in nixpkgs, others use no long supported features of mcp and would fail at runtime.

| Package | Broken dependency | Why it breaks |
|---|---|---|
| `hindsight-api-slim`, `pdf-mcp`, `mcp-clickhouse`, `powerview` | fastmcp | fastmcp-slim is marked broken |
| `adscan`, `gnome-frog` | posthog | posthog is marked broken |
| `obliteratus`, `rembg` | gradio | gradio is marked broken |
| `cai` | cai | uses `.inputSchema` |
| `mcp-reva` | mcp-reva | `McpError`, `streamablehttp_client` |
| `user-scanner` | user-scanner | old decorators; upstream pins `mcp<2` |
| `newelle` | newelle | `streamablehttp_client`, `.inputSchema` |
| `glitchtip` | glitchtip | imports `mcp.server.fastmcp` at startup |

Packages also affected by mcp bump, but doesn't edited by this pr because have other errors:
| Package | Broken dependency | Why it breaks |
|---|---|---|
| `aider-chat`,  `tftui` | posthog | posthog is marked broken |
| `atopile` | the package itself and posthog | are marked broken |
| `vectorcode` | the package itself and posthog | are marked broken |
| `crewai` | crewai | `streamablehttp_client`; upstream pins `mcp<2` |
| `semgrep`, `whispers` | semgrep | `semgrep` CLI imports `mcp.server.fastmcp` on start |
| `swaggerhole`, `mobsf` | semgrep | pull in semgrep via whispers / libsast |

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

This PR message was prepared with assistance from Claude Opus 5.5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583437
base-commit: e6ff54c81a4deb1f9488eaeda9e9df51f565871c
