From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] numix-gtk-theme: reinit at unstable-2021-06-08
Date: Tue, 29 Sep 2026 23:15:54 +0000
Message-ID: <568424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568424
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `numix-gtk-theme`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only listed in `propagatedUserEnvPkgs`, never a build input. It is
a GTK2 renderer, so only the GTK2 sub-theme needed it; the GTK3 themes are sassc-built CSS
plus a gresource bundle. Same approach as #553074 (arc-theme), #549215 (orchis-theme) and
#547790 (colloid-gtk-theme).

Changes from the removed expression:

- `gtk-engine-murrine` dropped.
- `scripts/utils.sh` no longer copies `gtk-2.0` into the installed theme.
- `__structuredAttrs`, `strictDeps`, and `--replace-fail`.

Installs `share/themes/Numix` with `gtk-3.0` and `gtk-3.20`, plus the metacity, openbox,
unity, xfwm4 and xfce-notify parts. No `gtk-2.0` and no dangling symlinks.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568424
base-commit: 05100e1c8e95aa12e9ca433113b2ebbe357baed4
