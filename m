From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rose-pine-gtk-theme: reinit at 2.2.0
Date: Wed, 30 Sep 2026 02:03:25 +0000
Message-ID: <568466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568466
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `rose-pine-gtk-theme`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only ever listed in `propagatedUserEnvPkgs`, never a build input.
It is a GTK2 renderer, so only the GTK2 sub-theme needed it. Same approach as #553074
(arc-theme), #549215 (orchis-theme) and #547790 (colloid-gtk-theme).

This one also depended on `gnome-themes-extra` and `gtk_engines`; the removed expression
annotated all three as "for Gtk2" in its own comments, and its `gtkrc` declares
`engine "clearlooks"` and `engine "murrine"`. `gtk_engines` is itself already removed from
nixpkgs, so dropping murrine alone would not have been enough. `gnome-themes-extra` stays in
nixpkgs of course — only its GTK2 engine was ever needed here, and nothing in the remaining
GTK3/GTK4 CSS references Adwaita.

Changes from the removed expression:

- `gtk-engine-murrine`, `gnome-themes-extra` and `gtk_engines` dropped.
- `gtk-2.0` is skipped at copy time via bash `extglob` rather than deleted afterwards. The
  install copies straight out of `$src`, so a later `rm` would have needed a
  `chmod -R u+w` first; skipping it avoids both.

Installs `rose-pine`, `rose-pine-dawn` and `rose-pine-moon`, each with `gtk-3.0`,
`gtk-3.20` and `gtk-4.0` plus the cinnamon, metacity, openbox, unity and xfwm4 parts. No
`gtk-2.0`, and `gtk+-2` is gone from the closure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568466
base-commit: 05100e1c8e95aa12e9ca433113b2ebbe357baed4
