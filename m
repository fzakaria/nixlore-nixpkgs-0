From: "RizRiyz" <RizRiyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] luvus: init at 0.11.0
Date: Tue, 28 Jul 2026 04:10:13 +0000
Message-ID: <546545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545
X-GitHub-Login: RizRiyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description of changes

Adds **Luvus** ([luvus.dev](https://luvus.dev)), mission control for AI coding agents. Luvus provides persistent panes, tabs, and workspaces that survive detach, a live sidebar of agent states, zero-config session resume, a built-in Git tab, first-class Git worktrees, and remote attach over SSH. It ships as a static Rust binary.

This replaces the earlier Bohay submission with Luvus v0.11.0. The upstream project, repository, package path, and installed binary are now all named `luvus`.

Upstream: https://github.com/RizRiyz/luvus

Notes for reviewers:

- `doCheck = false` because the upstream test suite spawns real PTYs and child processes and reads `$HOME`, which the Nix sandbox does not provide. Upstream CI runs the full suite on every push.
- The runtime tools Luvus invokes, `git`, `gh`, and `openssh`, are wrapped into `PATH` with `makeWrapper`. The user PATH remains appended, so user-installed newer tools take precedence.
- License: `agpl3Plus`.

#### AI assistance disclosure

Per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy), the packaging commit was prepared with assistance from Claude Code and OpenAI Codex and carries the appropriate trailers. The `maintainers: add rizriyz` commit was written by me without agent assistance. I am the upstream author and listed maintainer, have reviewed the derivation, built it locally on aarch64-darwin, and stand behind this submission.

#### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`?
- [x] Tested basic functionality: `nix-build -A luvus --no-out-link` succeeds and `luvus --version` prints `luvus 0.11.0`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546545
base-commit: a77731fd53197b90863ac5aaed62263e4f61490d
