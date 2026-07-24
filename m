From: "kbrdn1" <kbrdn1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gwm: init at 1.3.0
Date: Fri, 24 Jul 2026 12:27:03 +0000
Message-ID: <545222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545222
X-GitHub-Login: kbrdn1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #542900, which I accidentally killed: while bumping the init to the latest upstream release I force-pushed an amend made in a depth-1 clone, which rewrote the branch as a parentless root commit touching the whole tree. The branch was restored within minutes, but a PR whose head was force-pushed while closed cannot be reopened. No review feedback existed on it yet. The branch now carries the same two clean commits as before (`maintainers: add kbrdn1` + `gwm: init at 1.3.0`, one new file each).

Adds [gwm](https://github.com/kbrdn1/gwm-cli), a git worktree manager (Rust CLI + ratatui TUI) that creates worktrees from a per-repo `.gwm.toml` manifest and bootstraps each one by copying untracked files, refusing to inherit dependency symlinks, and running post-create hooks.

I am the upstream author and am adding myself as maintainer.

### Notes on the derivation

- **No system libgit2 / openssl.** `git2` is built with the `vendored-libgit2` feature and `libz-sys` with `static`, so libgit2 and zlib compile from source. `cmake` + `perl` cover the C side.
- **`git` is wrapped onto PATH.** gwm drives libgit2 for worktree operations but shells out to the `git` binary for sync, rename, clean and the TUI previews (14 call sites). It is a real runtime dependency that no library-level scan can infer, so it is wrapped rather than left to the user's environment.
- **Check phase needs `gitMinimal` + `writableTmpDirAsHomeHook`.** The suite drives the built binary against real repos. Without git on PATH, `gwm clean` (which gates on `git check-ignore`) fails safe and silently skips the reclaim a test asserts. Without a writable HOME, the default `worktree.base` of `{home}/cc-worktree/{repo}` resolves under the read-only `/homeless-shelter`. Both were found by running the build, not guessed.
- **`changelog` points at the per-version file**, not the root `CHANGELOG.md`: upstream moves entries into `changelogs/<version>.md` when cutting a release, so the root index is empty at the tag.
- `passthru.updateScript = nix-update-script { }` for version bumps.

### Things done

- Built on platform(s)
  - [x] aarch64-darwin
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - Full upstream test suite runs in the check phase (86 test binaries, 2100+ tests, all green).
  - `versionCheckHook` confirms `gwm --version` reports `1.3.0`.
  - Verified the wrapper puts `git-minimal` on PATH and that bash/zsh/fish completions install.
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` — n/a, new leaf package with no dependents.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545222
base-commit: 89448b2f047e56ccc4576d4709bfcf6f5a223daf
