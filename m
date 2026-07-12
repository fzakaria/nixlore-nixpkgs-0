From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] backrest.services.default: init
Date: Sun, 12 Jul 2026 11:33:21 +0000
Message-ID: <541020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using this with home-manager and nimi for a few months.
```nix
  imports = [
    flake-inputs.nimi.homeModules.default
  ];

  nimi.backrest = {
    services.backrest = {
      imports = [ pkgs.backrest.services.default ];
      backrest.dataDir = "${config.home.homeDirectory}/.local/share/backrest";
      backrest.configPath = "${config.home.homeDirectory}/.config/backrest/config.json";
    };
    settings.restart.mode = "up-to-count";
    settings.restart.time = 2000;
  };
```
There is an open PR which adds it for regular nixos module https://github.com/NixOS/nixpkgs/pull/422093, the pr is halted a bit, so I am opening this.

Currently I use `DyanmicUser = true;` and give the backrest service no capabilities, so it is not going to backup root or other user owned directories.
I will take some time to incorporate that PR's contributions into this and add @M0ustach3 as co author.

## TODO

- [x] `additionalPaths` from nixos module pr, now `extraPackages`
- [x] systemd hardening
- [x] basic nixos test
- [ ] other changes from nixos module pr
- [ ] more things noted in comments below
- [ ] home-manager module based on top of this modular service (in home-manager repo)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/541020
base-commit: 376c95ec3676fa527e55047a35bbae880e4450ae
