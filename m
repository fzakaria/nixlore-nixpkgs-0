From: "KintaraVault" <KintaraVault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yandex-music: 5.63.1 -> 5.116.3
Date: Wed, 26 Aug 2026 00:25:11 +0000
Message-ID: <556576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556576
X-GitHub-Login: KintaraVault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Switches `yandex-music` to the official Linux desktop client and updates it from 5.63.1 to 5.116.3.

Yandex now ships an official Linux build as an Electron `.deb`, published on a stable update feed (`https://desktop.app.music.yandex.net/stable/latest-linux.yml`) that the app's built-in updater consumes. This replaces the previous packaging, which repacked the Windows `.exe` from [cucumber-sp/yandex-music-linux](https://github.com/cucumber-sp/yandex-music-linux) with build-time `sed` patches of minified JS and had lagged behind upstream (5.63.1, while the official Linux client is at 5.116.3).

- Source is now the official amd64 `.deb`; only `resources/app.asar`, the hicolor icons and the desktop file are installed, running on the nixpkgs `electron` (tested with 43.4)
- Repack-specific package options (`trayEnabled`, `trayStyle`, `trayAlways`, `devTools`, `vibeAnimationMaxFps`, `customTitleBar`, `electronArguments`) are dropped: tray and title bar are handled natively by the official build's own settings
- Adds `passthru.updateScript` reading the official update feed; `ym_info.json` is removed as no longer needed
- Tray icon assets, which the official layout places next to the Electron binary, are packed into `app.asar` so the tray works with the nixpkgs `electron`
- Tested on x86_64-linux (NixOS 26.05pre, Wayland): the app launches, the UI renders, tray icon shows correctly, login and playback work

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

AI disclosure: this change was prepared with the assistance of an AI coding agent (ox-alpha), reviewed and tested by @KintaraVault; the commit carries an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/556576
base-commit: 25358bd3861c6a5d5111bc6f75c05050d8193b9c
