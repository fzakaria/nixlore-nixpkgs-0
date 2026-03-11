From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 11 Mar 2026 14:08:19 +0000
Message-ID: <498887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a `programs.atuin` module to enable atuin shell history integration system-wide, without requiring home-manager.

This implements most of the [options available](https://mynixos.com/home-manager/options/programs.atuin) in the home-manager [atuin module](https://github.com/nix-community/home-manager/blob/master/modules/programs/atuin.nix):

- Shell integration for bash, zsh, and fish (enabled by default)
- Configuration via `settings` (written to ~~[XDG_CONFIG_HOME/atuin/config.toml](https://docs.atuin.sh/cli/configuration/config/)~~ `/etc/atuin/config.toml`)
- Custom themes support
- Package selection via `package` option
- Additional flags via `flags` option
- Daemon option to enable the Atuin daemon as a systemd user service with socket activation. This is required for
some configurations such as root-on-zfs. Mirrors the daemon support available in the home-manager [atuin module](https://github.com/nix-community/home-manager/blob/master/modules/programs/atuin.nix).

Example usage:
```nix
programs.atuin = {
  enable = true;
  settings = {
    auto_sync = true;
    search_mode = "prefix";
  };
};
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/498887
base-commit: 1b1259fa2fa288fce6285b2933d035aa787a4bd8
