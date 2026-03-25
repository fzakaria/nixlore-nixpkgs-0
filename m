From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wayle: init at 0.2.1
Date: Wed, 25 Mar 2026 15:54:50 +0000
Message-ID: <503416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland Elements - A compositor agnostic shell with extensive customization (successor of [HyprPanel](https://github.com/Jas-SinghFSU/HyprPanel)) (NOTE: currently it only supports hyprland)
https://github.com/wayle-rs/wayle/

Home-manager PR: https://github.com/nix-community/home-manager/pull/8998

I have been daily driving Wayle since 2026-03-10 and constantly updating this PR, it is very well tested, including the cava module (which vendors libcava).

# This PR got merged

For instructions on how to use Wayle, go to https://github.com/PerchunPak/wayle/blob/0585dc87e247bcf218b8ea0461b2cfc97761297d/docs/guide/getting-started-nixos.md

## How to try it out

In your home-manager config, create a new folder with these files:

- `package.nix` - copy file from this PR ([link](https://raw.githubusercontent.com/PerchunPak/nixpkgs/refs/heads/wayle/pkgs/by-name/wa/wayle/package.nix))
- `module.nix` - copy home-manager PR ([link](https://raw.githubusercontent.com/isaacST08/home-manager/refs/heads/module/wayle/modules/services/wayle.nix))
- `default.nix`, this is where you can configure wayle, put this there:
```nix
# put this into your home-manager config
{ pkgs, lib, ... }:
{
  imports = [
    ./module.nix
    # if you are on 25.11, also add this
    # (lib.mkAliasOptionModule [ "services" "swww" ] [ "services" "awww" ])
  ];

  # then you can use it as a normal program
  services.wayle = {
    enable = true;
    package = pkgs.callPackage ./package.nix { };
    # tip: you can automatically translate your TOML config to Nix by running
    # nix-instantiate --eval --expr 'builtins.fromTOML (builtins.readFile ./config.toml)' | nixfmt
    settings = {
      modules = {
        clock = {
          format = "%H:%M:%S";
          dropdown-show-seconds = false;
        };
      };
    };
  };
}
```
Then you can import the folder as a usual module (`imports = [ ./wayle ];` where `./wayle` is the path to the folder you created before)

### Configuration

You can configure Wayle using its GUI settings menu using the `wayle-settings` command. After you configured everything, there should be a new `.config/wayle/runtime.toml` file. To automatically convert it to nix, run
```sh
nix-instantiate --eval --expr '(builtins.fromTOML (builtins.readFile ./config.toml)) // (builtins.fromTOML (builtins.readFile ./runtime.toml))' | nixfmt
```
Or if one of the files does not exist (you can replace `config.toml` with `runtime.toml`):
```sh
nix-instantiate --eval --expr 'builtins.fromTOML (builtins.readFile ./config.toml)' | nixfmt
```
If you want to edit the raw `config.toml` file: Wayle does not have documentation for config options yet, but you can use [tombi](https://github.com/tombi-toml/tombi) for word completion in `~/.config/wayle/config.toml` (note that it doesn't work when config is symlinked to `/nix/store`, you need to create a normal file first). Install it using [Neovim](https://github.com/neovim/nvim-lspconfig/blob/16812abf0e8d8175155f26143a8504e8253e92b0/doc/configs.txt#L9877) or [VSCode](https://marketplace.visualstudio.com/items?itemName=tombi-toml.tombi)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/503416
base-commit: bf2f7c3efd5e52b65b9941eb326dc269e2d7392a
