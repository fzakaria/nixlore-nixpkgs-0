From: "conao3" <conao3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vibe-kanban: init at 0.0.155
Date: Sat, 17 Jan 2026 14:55:22 +0000
Message-ID: <481048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481048
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Vibe Kanban is a task management tool for AI coding agents (Claude Code, Gemini CLI, Codex, Amp).
It provides task tracking, parallel/sequential execution, centralized MCP configuration, and remote project access via SSH.

Homepage: https://vibekanban.com

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

nix-review
```
$ nix run 'nixpkgs#nixpkgs-review' -- rev HEAD
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 243, done.
remote: Counting objects: 100% (145/145), done.
remote: Compressing objects: 100% (55/55), done.
remote: Total 243 (delta 110), reused 103 (delta 89), pack-reused 98 (from 2)
Receiving objects: 100% (243/243), 668.07 KiB | 7.11 MiB/s, done.
Resolving deltas: 100% (129/129), completed with 60 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master     -> refs/nixpkgs-review/0
$ git worktree add /home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d54597644a079ed1c9d87ff4cf/nixpkgs 4f43a6ca7863c5508a0c45cac54948ad49699ffd
Preparing worktree (detached HEAD 4f43a6ca7863)
Updating files: 100% (50736/50736), done.
HEAD is now at 4f43a6ca7863 yaziPlugins.jjui: init at 0-unstable-2026-01-17 (#481008)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d54597644a079ed1c9d87ff4cf/nixpkgs nixpkgs-overlays=/tmp/tmpdabx907_ -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff d08cc89f40d5a8d54597644a079ed1c9d87ff4cf
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d54597644a079ed1c9d87ff4cf/nixpkgs nixpkgs-overlays=/tmp/tmpdabx907_ -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package added:
vibe-kanban (init at 0.0.155)

$ nom build --file /nix/store/d61z39b7bh0mbqqfsd0nwd7hchfblka6-nixpkgs-review-3.6.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d54597644a079ed1c9d87ff4cf/nixpkgs nixpkgs-overlays=/tmp/tmpdabx907_' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d5459764┏━ Dependency Graph:
┃ ✔ review-shell 
┣━━━ Builds         
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 23:40:14 after 1s
--------- Report for 'x86_64-linux' ---------
1 package built:
vibe-kanban

Logs can be found under:
/home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d54597644a079ed1c9d87ff4cf/logs

$ /etc/profiles/per-user/conao/bin/nom-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d54597644a079ed1c9d87ff4cf/nixpkgs --argstr nixpkgs-config-path /tmp/tmp2_k4rpip.nix --argstr attrs-path /home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d54597644a079ed1c9d87ff4cf/attrs.nix --nix-path 'nixpkgs=/home/conao/.cache/nixpkgs-review/rev-d08cc89f40d5a8d54597644a079ed1c9d87ff4cf/nixpkgs nixpkgs-overlays=/tmp/tmpdabx907_' /nix/store/d61z39b7bh0mbqqfsd0nwd7hchfblka6-nixpkgs-review-3.6.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481048
base-commit: a131cdd65f275f3052ebdf42539c3106d7a2cf69
