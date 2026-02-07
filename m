From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Various: Move to Qt6
Date: Sat, 07 Feb 2026 12:13:15 +0000
Message-ID: <487941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487941
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main motivation for this is spyder, which depends on qtwebengine.
Part of https://github.com/NixOS/nixpkgs/pull/480196

## Testing methodology:
- `nixpkgs-review` to get rebuild list
- execute programs to make sure they start, both with `QT_QPA_PLATFORM=wayland` and `QT_QPA_PLATFORM=xcb`
- `nix why-depends` to ensure no qt5 leaks into qt6 apps
- Fix whatever was broken

## Programs Tested
- `magicgui`: dependency to `napari`, choses QT backend automatically now
- `napari`: Works on python 3.12 and 3.13
https://github.com/user-attachments/assets/70157020-a63a-4ce6-b0ca-4270ed673b92

- `python3.14Packages.napari`: broken because of `napari-npe2`, not Qt
- `angr-management`: runs
- `inkcut`: Updated to qt6, runs
https://github.com/user-attachments/assets/55e1c63e-6599-4233-8aa7-12a7f75f01f1

- `napari-console`: dependency for `napari`
- `qtawesome`: dependency for spyder
- `qtconsole`: dependency for spyder
- `superqt`: dependency for most of these, choses QT backend automatically now
- `enamix`: dependency to `inkcut`
- `rare`: Still runs, but update to Qt6 likely needs an update of the software and i do not have EpicGames to test
- `sasview`: already was qt6, runs
- `typstwriter`: already was qt6, runs
- `spyder`: Does not find kernels unless run with `nix-shell -I nixpkgs=. -p "(python3.withPackages (python-pkgs: [python-pkgs.spyder]))"`, but this issue exists on master already. I do not believe this is a blocker.
https://github.com/user-attachments/assets/d4947dd1-f6cd-43d8-b8c0-1f2bfe766ffe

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/487941
base-commit: 605ce345a1573958ede124887c77fed02eb6b860
