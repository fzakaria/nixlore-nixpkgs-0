From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 13:36:51 +0000
Message-ID: <438906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up to https://github.com/NixOS/nixpkgs/pull/438708#discussion_r2312087936, previously @khaneliman explicitly shadowed `buildVimPlugin` and `buildNeoVimPlugin` to ensure they are not used to build new plugins.

This PR takes things a step further, by asserting that _no_ attributes are defined in the `overrides.nix` overlay that aren't already present in the overlay's `super` (aka `prev`).

When initially added, the new assertion picked up the following package definitions:
```
nix-repl> pkgs.vimPlugins

      (stack trace omitted for brevity, see PR edit history)

       error: vimPlugins: the following attributes should not be defined in overrides.nix:
       - corePlugins
       - fzf-lua
       - haskell-tools-nvim
       - notmuch-vim
       - nvim-treesitter-parsers
       - parinfer-rust
       - rocks-nvim
       - rustaceanvim
       - ssr
```
...which I've resolved as part of this PR.

As the eval CI ignores `vimPlugins`, I _manually_ verified that all attributes touched in this PR still evaluate to the exact same derivation as on master. Including every `vimPlugins.nvim-treesitter-parsers` derivation.

I did this by running `nix-instantiate -A vimPlugins` on master and this branch, then comparing the out-paths:
```sh
$ nix-instantiate --expr '(import ./. { config = { allowAliases = false; allowBroken = true; allowUnfree = true; }; }).vimPlugins' > ../vimPlugins-pr.txt

$ git reset --hard upstream/HEAD

$ nix-instantiate --expr '(import ./. { config = { allowAliases = false; allowBroken = true; allowUnfree = true; }; }).vimPlugins' > ../vimPlugins-master.txt

$ diff ../vimPlugins-master.txt ../vimPlugins-pr.txt

```
I've attached the files for transparency:
- [vimPlugins-master.txt](https://github.com/user-attachments/files/22066710/vimPlugins-master.txt)
- [vimPlugins-pr.txt](https://github.com/user-attachments/files/22066711/vimPlugins-pr.txt)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/438906
base-commit: 1f1050bc80bf46dc6864025058df69387dfbb110
