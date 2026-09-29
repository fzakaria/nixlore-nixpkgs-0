From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gruvbox-material-gtk-theme: reinit at 0-unstable-2024-08-09
Date: Tue, 29 Sep 2026 23:15:57 +0000
Message-ID: <568425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568425
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `gruvbox-material-gtk-theme`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only listed in `propagatedUserEnvPkgs`, never a build input. It is
a GTK2 renderer, and this theme ships GTK3 and GTK4 variants alongside the GTK2 one, so only
the latter is lost. Same approach as #553074 (arc-theme), #549215 (orchis-theme) and
#547790 (colloid-gtk-theme).

Changes from the removed expression:

- `gtk-engine-murrine` dropped.
- The GTK2 themes are removed in `installPhase`.
- `__structuredAttrs` and `strictDeps`.

Installs `Gruvbox-Material-Dark` and `Gruvbox-Material-Dark-HIDPI` with `gtk-3.0` and
`gtk-4.0`, plus the cinnamon, gnome-shell, plank, xfwm4 and chrome parts and the matching
icon theme. No `gtk-2.0` and no dangling symlinks.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---

Written with assistance from Claude Code (Claude Opus 5); reviewed and built locally by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568425
base-commit: 05100e1c8e95aa12e9ca433113b2ebbe357baed4
