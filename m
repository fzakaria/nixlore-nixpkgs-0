From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix tray icon context menu of Qt 5 apps on KDE
Date: Thu, 19 Mar 2026 10:10:49 +0000
Message-ID: <501275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501275
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdbusmenu-qt is required for tray icon context menu support of libsForQt5.knotifications. Otherwise tray icons of Qt 5 apps on KDE will show an empty context menu. The package was dropped in #443745 so I added it back.

I encountered this problem and tested the fix on a somewhat weird setup: niri + waybar + plasma-integration + QT_QPA_PLATFORMTHEME=kde (to get KDE look-and-feel for Qt apps), but I expect the same applies to a normal KDE environment.

One can test this change with KeePassXC, which has a tray icon that can be enabled in settings, and is unfortunately still on Qt 5.

Before:
https://github.com/user-attachments/assets/2b772f7d-4295-4e9d-aa60-8777564f34d8

After:
https://github.com/user-attachments/assets/8388be99-a145-4b49-b96b-36a1513f2874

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/501275
base-commit: fccab4f1908099d637eb6b4e85cbb1078443478f
