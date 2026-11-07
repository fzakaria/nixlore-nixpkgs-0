From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.confetti-vim-syntax: init at 0.1.0
Date: Sat, 07 Nov 2026 17:14:14 +0000
Message-ID: <584580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584580
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/unclechu/confetti-vim-syntax
https://confetti.hgs3.me/

## Things done

Tested it with this example:
```sh
nix-build test.nix
echo 'foo { bar baz 123 + 321 "some string" }' | result/bin/vim-confetti-example +'colorscheme unokai' +'setfiletype confetti' -
```
https://github.com/user-attachments/assets/c49dfcfe-8f7b-469a-a66e-14f9657b16f4
```nix
{ pkgs ? import ./. {} }:

pkgs.vim-full.customize {
  name = "vim-confetti-example";

  vimrcConfig = {
    packages.confetti.start = [
      pkgs.vimPlugins.confetti-vim-syntax
    ];

    customRC = ''
      filetype plugin on
      syntax on

      augroup confetti_filetype_configuration
        autocmd!

        " Enable Confetti comments and dash-containing words.
        autocmd FileType confetti setlocal commentstring=#\ %s comments=b:# iskeyword+=45

      augroup END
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584580
base-commit: d2507f2edaf5a4ba9909656aba343873a137f0c0
