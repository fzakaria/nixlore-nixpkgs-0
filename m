From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pi-acp: init at 0.0.34
Date: Sat, 07 Nov 2026 14:02:18 +0000
Message-ID: <584498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584498
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `pi-acp` 0.0.34, the [Agent Client Protocol](https://agentclientprotocol.com) adapter for the pi coding agent (`pi-coding-agent`). With it, ACP clients like Zed or Berd (#580616) can run pi.

- `pi` comes from `pi-coding-agent`: the default command in `src/pi-rpc/command.ts` points at it, and `PI_ACP_PI_COMMAND` still overrides it. I set it in the source rather than in a wrapper because ACP clients start the terminal login as `node dist/index.js --terminal-login`, which would bypass a wrapper.
- The check phase runs upstream's tests (168 pass). Two of them write a fake `pi` launcher with a `#!/usr/bin/env node` shebang, which I replace with nixpkgs' node.

Besides the build I ran it from an ACP client: `initialize`, `session/new` and a prompt to a local model (llama-server, configured in pi's `models.json`) get the reply, with pi from nixpkgs.

numtide/llm-agents.nix already packages it; this one follows nixpkgs conventions and builds the same release.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

*Prepared with Claude Code (claude-opus-5-5); the commit carries an `Assisted-by:` trailer.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584498
base-commit: 3a3f45227590335c910508cfa2e4da6cbe39dff8
