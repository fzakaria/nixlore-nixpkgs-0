From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plano-theme: reinit at 4.0
Date: Wed, 30 Sep 2026 02:03:22 +0000
Message-ID: <568465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568465
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `plano-theme`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only ever listed in `propagatedUserEnvPkgs`, never a build input.
It is a GTK2 renderer, so only the GTK2 sub-theme needed it. Same approach as #553074
(arc-theme), #549215 (orchis-theme) and #547790 (colloid-gtk-theme).

It also depended on `gtk_engines`, which is itself already removed from nixpkgs ("archived
upstream and depends on the deprecated GTK2 engine"), so dropping murrine alone would not
have been enough.

Changes from the removed expression:

- `gtk-engine-murrine` and `gtk_engines` dropped.
- The GTK2 themes are no longer built. This needed two targeted patches rather than one
  glob: `Plano` has a `subdir('gtk-2.0')`, while `Plano-dark-titlebar` has none and instead
  builds its GTK2 theme through
  `meson.add_install_script('install-alt-gtk2-theme.sh', ...)`.

Installs `Plano` and `Plano-dark-titlebar`, each with `gtk-3.0` and `gtk-4.0`. No `gtk-2.0`,
and `gtk+-2` is gone from the closure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568465
base-commit: 0b5a4da9beb841a94b502a21b75d9225deb9dd99
