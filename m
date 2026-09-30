From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphite-gtk-theme: reinit at 2026-08-23
Date: Wed, 30 Sep 2026 01:49:37 +0000
Message-ID: <568455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568455
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `graphite-gtk-theme`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only ever listed in `propagatedUserEnvPkgs`, never a build input.
It is a GTK2 renderer, so only the GTK2 sub-theme needed it; the GTK3 and GTK4 themes are
sassc-built CSS. Same approach as #553074 (arc-theme), #549215 (orchis-theme) and #547790
(colloid-gtk-theme).

Changes from the removed expression:

- `gtk-engine-murrine` dropped.
- The GTK2 themes are removed after install. Note that colloid's
  `sed -i '/"$THEME_DIR\/gtk-2.0/d' install.sh` does **not** transfer here: this install.sh
  uses `${THEME_DIR}` and its GTK2 lines sit inside `if`/`else` blocks, so deleting them
  breaks the script (`syntax error near unexpected token 'else'`).
- `install_app` is patched out. It installs a `gnome-theme-switcher` GTK4 GUI into
  `$HOME/.local/{bin,share/applications}`, which is why the build otherwise fails with
  `mkdir: cannot create directory '/homeless-shelter'`. It is a 382-line Python/PyGObject
  application, not a theme, and shipping it properly would mean pulling in `python3`,
  `pygobject3`, `gtk4` and `wrapGAppsHook4`. Happy to split it into its own package if
  people want it.
- 2025-07-06 -> 2026-08-23 (new upstream tag).

Installs `share/themes/Graphite{,-Light,-Dark}` plus `-hdpi`/`-xhdpi` variants, 9 in total,
each with `gtk-3.0` and `gtk-4.0`. No `gtk-2.0`, no `$out/bin`, no dangling symlinks.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568455
base-commit: e38863e35dd6558bf6d050f87d90ad8700c6d85e
