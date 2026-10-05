From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] buzz-agent, buzz-dev-mcp, git-credential-nostr, git-sign-nostr, buzz-acp, buzz-backend-kubernetes: init at 0.5.28
Date: Mon, 05 Oct 2026 15:36:48 +0000
Message-ID: <570552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570552
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Depends on #577535** (`buzz-cli` -> 0.5.28, the Buzz release these build from). Until it merges, this PR also shows its commit; please review only the six `init` commits.

[Buzz](https://github.com/block/buzz) is Block's open-source, Nostr-based workspace for team chat, git hosting and AI agents. This adds six more tools from the same Rust workspace as `buzz-cli`. They inherit the source, version, Cargo hash and the darwin reproducibility fix from `buzz-cli` (`inherit (buzz-cli) version src cargoHash preBuild postPatch`), so `buzz-cli`'s `update.sh` moves all of them to each Buzz release together. buzz-desktop (#571723) then bundles their binaries instead of building them a second time.

- `buzz-agent`: an ACP agent that talks to LLM providers and uses MCP tools.
- `buzz-dev-mcp`: an MCP server with developer tools (files, shell, search).
- `git-credential-nostr`: a git credential helper that signs NIP-98 auth headers.
- `git-sign-nostr`: signs git commits and tags with Nostr keys (NIP-GS).
- `buzz-acp`: the harness that connects ACP agents (Goose, Codex, Claude Code, `buzz-agent`) to Buzz, for agents that run headless.
- `buzz-backend-kubernetes`: the provider that runs Buzz remote agents as Kubernetes pods.

**Patches and test skips, each linked upstream:**
- `git-sign-nostr` patches BIP-340 key validation, which broke with nostr 0.44 (block/buzz#6175). The fix is fetched from block/buzz#8031 with `fetchpatch2`.
- `buzz-dev-mcp` sets a writable `HOME` for one test (block/buzz#8035).
- `buzz-agent` skips two racy tests (one fixed on main by block/buzz#8129, the other open in block/buzz#5292) and one test that clears the environment, so it loses the CA bundle (block/buzz#8541).
- `buzz-acp` skips five tests that run fake agents from `#!/bin/bash` or `#!/usr/bin/env` scripts, which don't exist in the sandbox, and one that clears the environment like `buzz-agent`'s (both block/buzz#8541).

**Tests:** each package has a `passthru.tests` smoke test that runs offline in the sandbox. They cover:
- the ACP and MCP `initialize` handshakes (`buzz-agent`, `buzz-dev-mcp`);
- a signed NIP-98 git credential;
- a signed commit that git verifies as good;
- a prepared task that `buzz-acp run` completes against upstream's scripted ACP agent;
- the Kubernetes provider's `info` answer, which needs no cluster.
```
nix-build -A buzz-agent.tests -A buzz-dev-mcp.tests -A git-credential-nostr.tests -A git-sign-nostr.tests \
  -A buzz-acp.tests -A buzz-backend-kubernetes.tests
```
Co-maintainers are welcome.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- Tested, as applicable:
  - [x] Package tests at `passthru.tests`.
- [ ] Tested basic functionality of all binary files.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

Supersedes #569247, #569182, #569173, #569176.

*Prepared with Claude Code (claude-opus-5-5); the commits carry `Assisted-by:` trailers.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570552
base-commit: 768f83d0d1064fa99c1aefc00b1a0cfb524b05d2
