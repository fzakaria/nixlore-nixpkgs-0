From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fzf-git-sh: add unwrapped variant
Date: Mon, 24 Aug 2026 19:51:41 +0000
Message-ID: <556180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556180
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `fzf-git-sh-unwrapped`, which installs upstream's Bash/Zsh and Fish plugins unchanged so runtime commands such as `fzf` and `bat` are resolved from `PATH`.

Refactor the existing `fzf-git-sh` package to derive from the unwrapped package while retaining its absolute store substitutions, output layout, and runtime closure. The wrapped package also exposes `passthru.unwrapped`.

This addresses the sourcing concern raised in [#521555](https://github.com/NixOS/nixpkgs/issues/521555):

- Bash and Zsh checks source the installed plugin, verify its self-resolved path, and re-enter the installed script.
- The Fish check resolves the sibling `fzf-git.sh` path, delegates through Bash, and exercises `--run list_bindings`.
- PATH-only test doubles exercise `fzf` and `bat` resolution.
- The unwrapped output has no references to nixpkgs `fzf` or `bat` and the existing wrapped output retains both.

Automation disclosure: Codex (GPT-5) assisted with implementation, testing, and drafting this PR. I reviewed and edited myself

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/556180
base-commit: 02022d3791e41f5a448384d9c20b47009a9f0605
