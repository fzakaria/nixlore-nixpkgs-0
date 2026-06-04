From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Thu, 04 Jun 2026 22:19:37 +0000
Message-ID: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

When `qt6Packages` is defined in `all-packages.nix`, it uses `kdePackages`. However `kdePackages` extends `qt6Packages`. This means that e.g:

```nix
self: super: {
  kdePackages = self.kdePackages.override {
    qt6Packages = qt6Packages.overrideScope (selfQt6: superQt6: {
      # ...
    };
  };
}
```

Will fail to propagate the changes to `qt6Packages` that use `kdePackages`. This confusing UX can be avoided if we'd avoid using `kdePackages` inside `qt6Packages`, and let only `kdePackages` extend `qt6Packages`.

This is not a hard task, and it is done here. ~~However it does create a slightly weird situation where e.g `fcitx5-qt` is defined in `qt6-packages.nix` and hence is available in `qt6Packages.fcitx5-qt` and `kdePackages.fcitx5-qt`, but in contrast `qt6Packages.fcitx5-configtool` is not defined, just because it requires 2 KDE dependencies.~~ Note that `fcitx5-{configtool,with-addons}` packages were moved from `qt6Packages` to top-level (see commit messages for details).

This behavior is ~~very~~ a bit consistent I think, but the drawback of it appears to the end user: As a user who runs e.g `nix search fcitx5`, it is not clear why `fcitx5-configtool` is ~~inside `kdePackages`~~ top-level, while many other `fcitx5` attributes are in `qt6Packages`.

I'm not sure we are all ready to pay this small price, so comments are desired from @NixOS/qt-kde, and the maintainers of the renamed packages:

- `qtstyleplugin-kvantum`: cc @romildo & @Scrumplex
- `sierra-breeze-enhanced`: cc @A1ca7raz 
- `ktactilefeedback`: cc @OPNA2608 
- `fcitx5`: cc @poscat0x04 

CC also @rhendric, per https://discourse.nixos.org/t/rfc-nix-function-that-overrides-a-scope-with-automatic-inheritance-propagation/78025 .

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/528151
base-commit: eb542b79021ad4b6e4fcecafe02ddf0a4552721c
