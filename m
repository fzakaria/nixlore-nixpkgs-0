From: "wuyoli" <wuyoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kicad: fix paths inside compressed step files
Date: Mon, 02 Mar 2026 01:28:42 +0000
Message-ID: <495672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495672
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix the file paths inside the zip archives for each 3d model
I stumbled over this while trying to get step export via jobsets working.

### before
```
$ unzip -l /nix/store/bnywsijw6zl7855j7v7vnaz4vd5bzz6s-kicad-packages3d-123ddef066/share/kicad/3dmodels/Battery.3dshapes/BatteryClip_Keystone_54_D16-19mm.stpZ
Archive:  /nix/store/bnywsijw6zl7855j7v7vnaz4vd5bzz6s-kicad-packages3d-123ddef066/share/kicad/3dmodels/Battery.3dshapes/BatteryClip_Keystone_54_D16-19mm.stpZ
  Length      Date    Time    Name
---------  ---------- -----   ----
   140200  03-02-2026 00:32   nix/store/bnywsijw6zl7855j7v7vnaz4vd5bzz6s-kicad-packages3d-123ddef066/share/kicad/3dmodels/Battery.3dshapes/BatteryClip_Keystone_54_D16-19mm.step
---------                     -------
   140200                     1 file
```
### after
```
$ unzip -l /nix/store/bssw2qy58l7i00pzc9gsf8qq4v6mpfki-kicad-packages3d-123ddef066/share/kicad/3dmodels/Battery.3dshapes/BatteryClip_Keystone_54_D16-19mm.stpZ
Archive:  /nix/store/bssw2qy58l7i00pzc9gsf8qq4v6mpfki-kicad-packages3d-123ddef066/share/kicad/3dmodels/Battery.3dshapes/BatteryClip_Keystone_54_D16-19mm.stpZ
  Length      Date    Time    Name
---------  ---------- -----   ----
   140200  03-02-2026 01:24   BatteryClip_Keystone_54_D16-19mm.step
---------                     -------
   140200                     1 file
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495672
base-commit: 5f99f468c2a3cf7747f58745d5aced6037266b4d
