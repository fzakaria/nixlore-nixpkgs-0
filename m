From: "luchiniatwork" <luchiniatwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git-gtr: init at 2.0.0
Date: Sat, 29 Nov 2025 18:54:09 +0000
Message-ID: <466343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466343
X-GitHub-Login: luchiniatwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add `git-gtr` (git-worktree-runner) version 2.0.0, a portable, cross-platform CLI for managing git worktrees with ease.

**Homepage:** https://github.com/coderabbitai/git-worktree-runner

This tool automates per-branch worktree creation, configuration copying, dependency installation, and workspace setup for efficient parallel development with AI tools like Claude, Aider, and Codex.

### Features
- Create and manage git worktrees with simple commands
- Integration with editors (VSCode, Cursor, Zed, Vim, Emacs, etc.)
- Integration with AI coding tools (Claude, Aider, Codex, etc.)
- Shell completions for bash, zsh, and fish

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (pure bash script, should work - no local builder available)
  - [ ] x86_64-darwin (pure bash script, should work - no local builder available)
  - [ ] aarch64-darwin (pure bash script, should work - no local builder available)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

### Testing performed
```console
$ nix-build -A git-gtr
/nix/store/...-git-gtr-2.0.0
$ ./result/bin/git-gtr --version
git gtr version 2.0.0
$ ./result/bin/git-gtr doctor
Running git gtr health check...
[OK] Git: git version 2.51.2
[OK] Repository: ...
[OK] Platform: linux
Everything looks good!
$ nix-build -A git-gtr.tests.version
/nix/store/...-git-gtr-2.0.0-test-version
```
### nixpkgs-review output
```
--------- Report for 'x86_64-linux' ---------
1 package built:
git-gtr
```
### Note on cross-platform support
This is a pure bash script package with no compiled binaries. It uses `lib.platforms.unix` which includes all Unix-like platforms. The only runtime dependency is `git`, which is available on all supported platforms. I don't have local builders for other architectures, but ofborg CI should verify builds on other platforms.
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466343
base-commit: e750de24ba824f6490719e3caf15a16cd00d29d1
