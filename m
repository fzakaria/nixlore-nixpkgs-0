From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/rosenpass, tdlib: declare ssh and curl in runtimeInputs
Date: Mon, 28 Sep 2026 20:26:40 +0000
Message-ID: <568007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568007
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two scripts run commands they don't declare, and only work because the host happens to provide them:

- `nixos/tests/rosenpass`: the interactive nodes' `gen-keys` runs `ssh` and `scp` with only `rosenpass` in `runtimeInputs`. Adds `pkgs.openssh`.
- `tdlib`: the update script calls `curl` with only `jq` and `common-updater-scripts` in `runtimeInputs`. Adds `curl`.

Verified: the tdlib update script builds (including its shellcheck) on aarch64-darwin with curl on its PATH; the rosenpass `gen-keys` derivation evaluates with openssh on its PATH.

Found with an undeclared-command lint I'm writing for statix ([onnimonni/statix](https://github.com/onnimonni/statix/tree/devenv)). AI disclosure: the changes, commit messages and this description were drafted with Claude Code (Claude Opus 5.5); commits carry `Assisted-by` trailers. Draft until I've reviewed them.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin (tdlib update script only)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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

https://claude.ai/code/session_01NFjjzzesiZ517TYSeSM533

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568007
base-commit: 20ed14a09e397116078e9ab45dc2aaceed7768f9
