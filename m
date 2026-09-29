From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pop-gtk-theme: reinit at 5.5.1
Date: Tue, 29 Sep 2026 22:20:48 +0000
Message-ID: <568404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568404
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `pop-gtk-theme`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only ever listed in `propagatedUserEnvPkgs`, never in
`nativeBuildInputs`/`buildInputs`. The engine is a GTK2 renderer, and the GTK3/GTK4
themes are plain CSS plus a gresource bundle, so only the GTK2 theme is actually lost.
Same approach as #553074 (arc-theme), #549215 (orchis-theme) and #547790
(colloid-gtk-theme).

Changes from the removed expression:

- `gtk-engine-murrine` dropped.
- The GTK2 theme is no longer built. `gtk/src/{dark,light}/meson.build` call
  `subdir('gtk-2.0')` unconditionally, so it is patched out.
- `inkscape` and `optipng` dropped. They existed only for the `render-*.sh` scripts,
  which live under `gtk-2.0/` and are developer tools: meson never invokes them, and the
  PNG assets it installs are checked into the repo. This also retires the
  `INKSCAPE="/usr/bin/inkscape"` / `OPTIPNG="/usr/bin/optipng"` substitutions, which were
  written for the inkscape 0.x CLI.
- `gtk3` replaced by `glib`, which is what actually provides `glib-compile-resources`.
  `gdk-pixbuf` and `librsvg` dropped; nothing in the remaining build uses them.
- v5.4.4 (pinned as a bare rev, dated 2021-08-19) -> v5.5.1, plus `nix-update-script`.
- `__structuredAttrs`, `strictDeps`, and `tag` instead of `rev`.
- Added myself as maintainer; the package had none.

Output contains `share/themes/{Pop,Pop-dark}` with `gtk-3.0` and `gtk-4.0`, plus the
`gnome-shell` and `sounds` components as before. No `gtk-2.0`, and no dangling symlinks
(`Pop-dark` symlinks into `Pop`, both are in the same output).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568404
base-commit: f49cd5700124c5bf702f8d39e3698229c6babce1
