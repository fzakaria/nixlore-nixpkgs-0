From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] edmarketconnector: add addonLibs
Date: Sat, 07 Mar 2026 12:30:08 +0000
Message-ID: <497541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497541
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an `addonLibs` attribute to the `edmarketconnector` package.
This allows one to add extra pip packages to the Python environment used by EDMC, for example to use plugins such as ExploData (dependency of BioScan and Pioneer). That plugin requires the `sqlalchemy` module, which can now be added using `overrideAttrs`:
```nix
{ pkgs, ... }: {
  home.packages = [ # or environment.systemPackages
    (edmarketconnector.overrideAttrs (finalAttrs: prevAttrs: {
      addonLibs = with python3.pkgs; [sqlalchemy];
    }))
  ];
}
```
~~The naming was chosen similar to home-manager's `extraSpecialArgs`.~~ The new (and better) name was suggested by @ToasterUwU.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/497541
base-commit: 8b6ba63db237dafe9c036d007c306b4ec204f84d
