From: "capsudo" <capsudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Beeper - fix launcher badge
Date: Tue, 09 Jun 2026 13:46:48 +0000
Message-ID: <529945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529945
X-GitHub-Login: capsudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes issue #529862. Changes:

- Adds libunity as a runtime dependency.
- Use `BeeperTexts.desktop` for the launcher instead of lowercase version.

Beeper calls Electron's app.setBadgeCount(), but launcher badges were not displayed before this fix because Electron, which Beeper uses, implements Linux badges by dynamically loading libunity, but since it was not bundled in the AppImage it did nothing.

Additionally, Beeper emits launcher updates for BeeperTexts.desktop, while nixpkgs installs beepertexts.desktop. Launcher matching is case-sensitive so I added a fix to produce a desktop file matching the app id used in emitted DBUS signal. 

## What are launcher badges

A badge count is the red little dot showing a number on a launcher icon, in the case of Beeper it is the number of unread threads.

## How launcher badge updates are implemented on linux

The de-facto standart is to use Unity Launcher API. This is supported by major shells like Gnome or KDE.
Electron apps use libunity which establish a DBUS connection and sends a signal indicating badge count change.
This signal is watched by the launchers (for instance Dash to Dock or Dash to Panel) and they update the badge count accordingly.

## Future

As I said in the issue Electron removed the libunity implementation in Electron 44 but it might be a while before Beeper switches to it so this fix is useful in the meantime (Beeper from nix pkgs 25.11 ( v4.2.179) uses Electron 38 and Beeper from nixos-unstable (v4.2.892) uses Electron 41).

When this package eventually uses Electron 44 we should remove this libunity runtime dependency and maybe re-implement the launcher badge update  as a patch if Electron does not implement it at all anymore.  

## Things done

Tested with GNOME Dash-to-Dock and Dash-to-Panel. Launcher badge updates now match Beeper's unread thread count.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. **I did run the command `nix run nixpkgs#nixpkgs-review -- rev HEAD` but it never completed on my low perf laptop**
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Tested launcher badge updates with GNOME Dash-to-Dock and Dash-to-Panel
- [x] Tested compilation using `nix build .#beeper`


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
GitHub: https://github.com/NixOS/nixpkgs/pull/529945
base-commit: 8134211250bbde54c544ade8afa862d7cf4514de
