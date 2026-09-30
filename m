From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jasper-gtk-theme: reinit at 0-unstable-2025-04-02
Date: Wed, 30 Sep 2026 01:49:42 +0000
Message-ID: <568457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568457
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `jasper-gtk-theme`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only ever listed in `propagatedUserEnvPkgs`, never a build input —
it is a GTK2 renderer, so only the GTK2 sub-theme needed it. Same approach as #553074
(arc-theme), #549215 (orchis-theme) and #547790 (colloid-gtk-theme).

Changes from the removed expression:

- `gtk-engine-murrine` dropped.
- `gnome-themes-extra` dropped as well. The GTK2 `.rc` files declare `engine "adwaita"`, so
  it was here to supply that GTK2 engine, and it pulled `gtk+-2.24.33` into the closure for
  it. With the GTK2 theme no longer installed the engine is unused and the closure is free
  of GTK2. Nothing in the remaining GTK3/GTK4 CSS references Adwaita, so the GTK3 half of
  `gnome-themes-extra` was never in play here.
- The GTK2 themes are removed after install.
- The inline `HOME="$TMPDIR"` is gone: the build does not need a writable HOME.

Installs 9 `Jasper*` variants, each with `gtk-3.0` and `gtk-4.0`. No `gtk-2.0` and no
dangling symlinks.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568457
base-commit: e38863e35dd6558bf6d050f87d90ad8700c6d85e
