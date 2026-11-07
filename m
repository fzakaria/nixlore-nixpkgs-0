From: "fcoury" <fcoury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] red-editor: init at 0.12.0
Date: Sat, 07 Nov 2026 01:39:33 +0000
Message-ID: <584233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584233
X-GitHub-Login: fcoury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Red](https://getred.dev) ([source](https://github.com/codersauce/red)), a modal terminal text editor written in Rust with LSP support and a built-in plugin runtime. I'm its author and will maintain the package.

The binary is installed as `red-editor`, because `red` is already provided by the `red` package (the Red programming language) and by GNU ed. It is wrapped with `git` on `PATH` for Red's Git integration. Project search is built in since 0.12.0, so ripgrep is no longer needed. The check phase runs the upstream `self_check` integration test rather than the full suite, which needs terminals and language servers. The install check runs `versionCheckHook` and the binary's own `--self-check`.

AI disclosure: the package expression, commit messages and this description were drafted with Claude Code (claude-opus-5-5). I reviewed them and the build results below before submitting, and both commits carry `Assisted-by:` trailers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

aarch64-darwin evaluates; I haven't built it there.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/584233
base-commit: 43d9929d811121f6e8de8cdc58bca688691817e8
