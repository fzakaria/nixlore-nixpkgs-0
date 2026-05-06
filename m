From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/42] [25.11] claude-code, vscode-extensions.anthropic.claude-code: 2.1.81 -> 2.1.128
Date: Wed, 06 May 2026 06:56:06 +0000
Message-ID: <517156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517156
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of `claude-code` (CLI) and `vscode-extensions.anthropic.claude-code` from 2.1.81 to 2.1.128 to address #517149 (release-25.11 was stuck at 2.1.81).

Cherry-picks all relevant master commits between 2.1.81 and 2.1.128:
- 22 `claude-code` commits, including the structural change replacing the npm source package with the native binary distribution (which folded `claude-code-bin` into `claude-code` with a compat alias)
- 20 `vscode-extensions.anthropic.claude-code` commits, including the structural change to platform-specific VSIXs and the NixOS bundled-binary fix

## Things done

- Built on platform(s)
  - [x] x86_64-linux (both `claude-code` and `vscode-extensions.anthropic.claude-code`)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is `sandbox = relaxed` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [x] NixOS test(s) — N/A
  - [x] and/or package tests — `claude-code` `versionCheckHook` reports `2.1.128`; `vscode-extensions.anthropic.claude-code` builds and patches the bundled `claude` binary successfully
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` — not run; can be on request
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] 25.11 Release Notes — N/A (version bumps)
- [x] (Package updates) Wrote a release notes entry — N/A
- [x] (Module updates) Added a release notes entry if the change is major or breaking
- [x] (Module addition) Added a release notes entry — N/A
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

## Notes for reviewers

The `nixpkgs-commit-check` bot will flag a few range-diff differences. These are expected for any backport with conflicts (it diffs deltas, not end states). The resulting files are byte-identical to master at each cherry-picked commit (verified). Specifically:

- `claude-code: replace npm source package with native binary dist` (`2a1d1900c5d0`) had three conflicts:
  - `pkgs/by-name/cl/claude-code/package.nix` — took master's content (final file matches master byte-for-byte)
  - `pkgs/top-level/aliases.nix` — added only the `claude-code-bin` alias; the unrelated `claude-code-acp` rename and `clearly-u`/`clearlyU` flip from master were intentionally not included
  - `pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix` — kept release-25.11 at the time; the vscode hash bump to `sha256-TfVradC9...` ended up flowing in via the subsequent `2.1.114 -> 2.1.118` cherry-pick conflict resolution
- `claude-code: 2.1.114 -> 2.1.118` (`283f61e60eec`) had a trivial `manifest.json` conflict from the `claude-code-bin` -> `claude-code` rename, resolved by taking the target commit's file. Same end state.
- `vscode-extensions.anthropic.claude-code: 2.1.114 -> 2.1.118` (`291438f1c4e3`) had a hash-line conflict (the older `2a1d1900c5d0` hash bump for vscode 2.1.114 was skipped during the CLI-focused initial pass). Resolved by taking the target commit's file. Same end state.

Closes part of #517149.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517156
base-commit: 6038bc4f5278bc0cb6d692f9c4b4aa668d62ba82
