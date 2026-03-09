From: "everettjf" <everettjf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] microclaw: init at 0.9.0
Date: Mon, 09 Mar 2026 07:00:10 +0000
Message-ID: <498144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498144
X-GitHub-Login: everettjf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [MicroClaw](https://github.com/microclaw/microclaw), a self-hosted Rust chat agent that runs on Telegram, Discord, Slack, Feishu/Lark, Matrix and its own built-in web UI. It supports tool execution, scheduled tasks and persistent memory.

- Release: https://github.com/microclaw/microclaw/releases/tag/v0.9.0
- The package builds only the `microclaw` server binary (`cargoBuildFlags = [ "--package" "microclaw" ]`). The GPUI desktop crates are vendored by `cargoHash` but not compiled.
- The embedded web UI is built offline with `fetchNpmDeps`.
- The Rust test suite runs in the sandbox. One test that needs DNS is skipped.
- `versionCheckHook` checks `microclaw --version`, and `nix-update-script` is set as `passthru.updateScript`.

## AI disclosure

Per the automation/AI policy: the package expression, the helper script I use to refresh this branch, this PR description and my comments were drafted with Claude Code (models: Claude Fable 5.1 and Claude Opus 5.5). The commit carries the matching `Assisted-by:` trailers. I am the upstream author of MicroClaw. I reviewed `package.nix` and the maintainer-list entry myself, built and tested the package as checked below, and I'm happy to answer questions about any part of it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498144
base-commit: 7d940f867f5df5b8363bde280245a801ba6fde4e
