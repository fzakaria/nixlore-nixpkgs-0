From: "gavinmcc" <gavinmcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pwsafe: add wrapGAppsHook3
Date: Tue, 10 Nov 2026 05:14:33 +0000
Message-ID: <585916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585916
X-GitHub-Login: gavinmcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pwsafe (wxWidgets on GTK 3) isn't wrapped, so it can't find GTK 3's GSettings
schemas and aborts as soon as it opens a GTK file chooser (e.g. "Browse..." in the
open-database dialog) unless the desktop session happens to provide them. On GNOME
on NixOS 26.05, whose session has the GTK 4 schemas but not GTK 3's:
```
$ pwsafe        # then "Browse..."
(pwsafe:122366): GLib-GIO-ERROR **: 20:45:38.470: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Aborted
```
Adding `wrapGAppsHook3` wraps the binary with the GTK 3 schemas and the usual
GIO/GDK environment, as for other GTK 3 apps.

AI disclosure: Claude Code (Claude Opus 5.5) diagnosed the crash, wrote the change
and drafted this description; I reviewed the change and tested it myself as below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`: on current
    master (1.25.0), "Browse..." aborts as above without this change and opens the
    file chooser with it.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585916
base-commit: 5c5a84ceb42c94858fb3dc414a3a68c545c29c6c
