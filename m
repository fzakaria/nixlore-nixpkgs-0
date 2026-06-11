From: "guilhermeprokisch" <guilhermeprokisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sessiongrep: init at 0-unstable-2026-06-03
Date: Thu, 11 Jun 2026 17:16:58 +0000
Message-ID: <530796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530796
X-GitHub-Login: guilhermeprokisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [`sessiongrep`](https://github.com/braincompany/sessiongrep): a local-first CLI to search, inspect, export, and resume Claude Code, Codex CLI, and Cursor sessions, plus an MCP server (`sessiongrep-mcp`) for agent-driven recall.

Upstream has no tagged release yet, so this packages the latest commit using the `unstable` versioning convention (`0-unstable-<date>`), fetched by `rev`.

- Built with `rustPlatform.buildRustPackage` from the committed `Cargo.lock`.
- Produces two binaries: `sessiongrep` (set as `meta.mainProgram`) and `sessiongrep-mcp`.
- `rusqlite` is built with the `bundled` feature (SQLite compiled from C); builds cleanly under the standard stdenv with no extra inputs.

I'm packaging this and listing myself as maintainer. The package is not platform-restricted; I verified both Darwin targets locally and rely on OfBorg for the Linux builders.

## Things done

- Built on platform(s)
  - [x] aarch64-darwin
  - [x] x86_64-darwin
  - [ ] aarch64-linux (left to OfBorg — no Linux builder available locally)
  - [ ] x86_64-linux (left to OfBorg — no Linux builder available locally)
- [x] For new packages: there is a maintainer entry and I am listed as a maintainer.
- [x] Ran `nixfmt` on the changed files.
- [x] Tested execution of all binary files (`sessiongrep --version` -> `0.1.0`; `sessiongrep-mcp` starts its MCP server).
- [x] `meta.description`, `meta.homepage`, `meta.license`, `meta.maintainers`, and `meta.mainProgram` are set.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530796
base-commit: c7b65c538b64f8a9fa171b346905ac2ce51af1ff
