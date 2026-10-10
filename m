From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] tree-sitter: 0.26.11 -> 0.27.1
Date: Sat, 10 Oct 2026 23:57:21 +0000
Message-ID: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/tree-sitter/tree-sitter/releases/tag/v0.27.1
Diff: https://github.com/tree-sitter/tree-sitter/compare/v0.26.11...v0.27.1

wasmtime got bumped v36 (LTS) -> v48 (LTS) before 0.27.0: https://github.com/tree-sitter/tree-sitter/pull/5887/changes/4e4feaec986cc3f5f09ef6e570217a486dc17b03
We could drop v36 now since there are no nixpkgs-internal pkgs that depend on that version.

I checked this build against `master`, I don't really have the resources to build `staging` atm.

Also split the tree-sitter derivation into a multi-output derivation to reduce the size when used as a library, and fixing the pkgsStatic build (incorporates https://github.com/NixOS/nixpkgs/pull/569502 but adds a further fix when building with `wasmSupport = true;`)

I built all of
```nix
let
  pkgs = import ./. {
    config = { };
    overlays = [ ];
  };

  treesitter-grammars = with pkgs.pkgsCross.wasm32-wasip1.vimPlugins.nvim-treesitter-parsers; [
    nix
    python
  ];
  treesitter-queries = map (p: p.associatedQuery) treesitter-grammars;
in
{
  tree-sitter = pkgs.tree-sitter;
  tree-sitter-tests = pkgs.tree-sitter.tests;
  tree-sitter-optionals = pkgs.tree-sitter.override {
    wasmSupport = true;
    webUISupport = true;
  };
  tree-sitter-static = pkgs.pkgsStatic.tree-sitter;

  # check that neovim WASM grammars still work:
  # - `:checkhealth vim.treesitter` for `WASM parser support: true`
  # - open a Nix/Python file + `:InspectTree`
  neovim = pkgs.wrapNeovim (pkgs.neovim-unwrapped.override { wasmSupport = true; }) {
    configure.packages.myPlugins.start = treesitter-grammars ++ treesitter-queries;
  };
}
```
on `master` and everything worked on my end (x86_64-linux).

Closes https://github.com/NixOS/nixpkgs/pull/521961
Closes https://github.com/NixOS/nixpkgs/pull/569502
Closes #558119

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572638
base-commit: fb8b20b20e4e758fee450ab5f869b5fbe94cc5c4
