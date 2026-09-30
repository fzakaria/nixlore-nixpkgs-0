From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zuki-themes: reinit at 4.0-unstable-2026-10-01
Date: Wed, 30 Sep 2026 02:03:16 +0000
Message-ID: <568463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568463
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `zuki-themes`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only ever listed in `propagatedUserEnvPkgs`, never a build input.
It is a GTK2 renderer, so only the GTK2 sub-theme needed it. Same approach as #553074
(arc-theme), #549215 (orchis-theme) and #547790 (colloid-gtk-theme).

It also depended on `gtk_engines`, which is itself already removed from nixpkgs ("archived
upstream and depends on the deprecated GTK2 engine"), so dropping murrine alone would not
have been enough.

Changes from the removed expression:

- `gtk-engine-murrine` and `gtk_engines` dropped.
- The GTK2 themes are no longer built: `subdir('gtk-2.0')` is patched out of each per-theme
  `gtk/src/*/meson.build`. `meson_options.txt` is empty upstream, so there is no option to
  toggle.

Installs 5 `Zuki*` variants with `gtk-3.0` and `gtk-4.0`. No `gtk-2.0`, and `gtk+-2` is gone
from the closure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568463
base-commit: 8a3dee0d08f2bf1c89a1ea271b2b0657f1f4a0e2
