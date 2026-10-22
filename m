From: "ayush5harma" <ayush5harma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] claude-code-rust: init at 0.16.1
Date: Thu, 22 Oct 2026 19:20:26 +0000
Message-ID: <577499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577499
X-GitHub-Login: ayush5harma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `claude-code-rust` (binary `claude-rs`), an alternative terminal frontend for Claude Code written in Rust on Ratatui. It runs sessions through Anthropic's official Agent SDK via a local TypeScript bridge (run on Bun), so the account, models, tools and MCP servers are those of Claude Code itself; only the interface differs. The wrapper points the SDK at nixpkgs' `claude-code`, disables the self-update check, and limits platforms to those `claude-code` supports. Homepage: https://github.com/srothgan/claude-code-rust (Apache-2.0, actively released).

Also adds the maintainer entry `ayush5harma` as a separate commit.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (`claude-rs --version`, `--help`; upstream test suite and `versionCheckHook` run in the build; man pages and shell completions generated.)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

## AI assistance disclosure

Both commits carry `Assisted-by:` trailers. The package expression and this PR description were prepared with Claude Code (Claude Opus 5.5 and Claude Sonnet 5.5). The build, the test suite and the binary were run, not just read. Because the author's own full review is still pending, the last two boxes above are left unticked and this is opened as a draft until that review is done.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577499
base-commit: 2cb8c7241bb517eef79ff9e2d146511c4a88d017
