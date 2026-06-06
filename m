From: "HexoKnight" <HexoKnight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.*: ensure `passthru.vimPlugin = true`
Date: Sat, 06 Jun 2026 17:34:18 +0000
Message-ID: <528883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528883
X-GitHub-Login: HexoKnight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was writing a function to separate vim plugins from other packages and realised that the `jupytext-nvim` plugin was missing the `passthru.vimPlugin` that other vim plugins had.
As it turns out there are more than a few plugins like this, as the nix expression below shows.

This PR fixes all the cases I identified (mostly due to overwriting `passthru` or bypassing `buildVimPlugin`).
It also adds a test although I'm not sure it's really needed so lmk and I'll remove it.
```nix
# test.nix
let
  pkgs = import ./. { };
  lib = pkgs.lib;
in
lib.attrNames (
  lib.filterAttrs (
    name: elem:
    # exclude non-evaling plugins
    (lib.tryEval elem).success
    # exclude non-plugins
    && lib.isDerivation elem
    && name != "corePlugins"
    # show only plugins that don't have `vimPlugin = true`
    && elem.passthru.vimPlugin or false != true
  ) pkgs.vimPlugins
)
```
```bash
$ nix eval --file test.nix
[ "chad" "chadtree" "coq_nvim" "deoplete-khard" "fcitx-vim" "jupytext-nvim" "magma-nvim" "magma-nvim-goose" "ncm2-jedi" "notmuch-vim" "parinfer-rust" "vim-beancount" "vim-mediawiki-editor" ]
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/528883
base-commit: 34271097e4fc798121cfc7fee1120ab01cd7da4c
