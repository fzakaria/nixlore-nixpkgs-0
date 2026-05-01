From: "gui-wf" <gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] simple-completion-language-server: unstable-2025-07-29 -> unstable-2026-04-21
Date: Fri, 01 May 2026 23:16:38 +0000
Message-ID: <515657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515657
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Bumps `simple-completion-language-server` to upstream commit
[f8319589](https://github.com/estin/simple-completion-language-server/commit/f8319589ab87b18f441627999f4a8316dd712234)
(2026-04-21).

The key fix in this range is commit
[f8bcae87](https://github.com/estin/simple-completion-language-server/commit/f8bcae87)
(2026-02-27), which adds an explicit `textEdit` range to word completions.
This resolves a duplication bug in Helix where accepting a hyphenated
suggestion mid-word produced doubled prefixes - e.g. typing `home-ma` and
accepting `home-manager` would yield `home-home-manager`. See upstream issue
[estin/simple-completion-language-server#200](https://github.com/estin/simple-completion-language-server/issues/200).

## Tested via

- [x] `nix-build -A simple-completion-language-server` passes (all 11 upstream tests green)
- [x] Binary runs: `./result/bin/simple-completion-language-server --help`
- [x] `nix fmt` reports no formatting changes needed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515657
base-commit: f10e56e024a6746c3d221ff4c20a61f3d3d836f5
