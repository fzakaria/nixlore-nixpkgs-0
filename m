From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-sitter-grammars.tree-sitter-confetti: init at 0.1.0
Date: Sat, 07 Nov 2026 16:16:35 +0000
Message-ID: <584556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584556
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added [Confetti](https://confetti.hgs3.me/) Tree-sitter grammar: https://github.com/unclechu/tree-sitter-confetti

## Things done

Tested it with Neovim using this example:
```sh
nix-build test.nix
echo 'foo { bar 123 + 321 "some string" }' | result/bin/nvim '+colorscheme unokai' '+setfiletype confetti'
```
https://github.com/user-attachments/assets/0472feac-0874-4b1c-ac9c-ecbd3df0cf58
```nix
{ pkgs ? import ./. {} }:

pkgs.neovim.override {
  configure = {
    packages.treesitter.start = [
      (pkgs.vimPlugins.nvim-treesitter.withPlugins (grammars: [
        grammars.tree-sitter-confetti
      ]))
    ];

    customRC = ''
      lua << EOF

      -- Recognize `*.confetti` files.
      vim.filetype.add({ extension = { confetti = "confetti" } })

      -- Create the autocommand group, clearing previous registrations.
      local group = vim.api.nvim_create_augroup(
        "confetti_filetype_configuration",
        { clear = true }
      )

      -- Configure Confetti buffers.
      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        pattern = "confetti",
        callback = function(ev)
          -- Enable Confetti hash-sign comments.
          vim.opt_local.commentstring = "# %s"
          vim.opt_local.comments = "b:#"

          -- Make dashes part of words.
          vim.opt_local.iskeyword:append("-")

          -- Enable Tree-sitter highlighting for this buffer.
          vim.treesitter.start(ev.buf)
        end,
      })

      EOF
    '';
  };
}
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584556
base-commit: 5fc21a017280362df669821cccb425b4bfe816cb
