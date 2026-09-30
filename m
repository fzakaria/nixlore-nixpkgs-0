From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flat-remix-gtk: reinit at 20240730
Date: Wed, 30 Sep 2026 02:03:08 +0000
Message-ID: <568460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568460
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `flat-remix-gtk`, dropped in #544598 along with `gtk-engine-murrine`.

`gtk-engine-murrine` was only ever listed in `propagatedUserEnvPkgs`, never a build input.
It is a GTK2 renderer, so only the GTK2 sub-theme needed it. Same approach as #553074
(arc-theme), #549215 (orchis-theme) and #547790 (colloid-gtk-theme).

Changes from the removed expression:

- `gtk-engine-murrine` dropped.
- The GTK2 themes are removed in `postInstall`. The copy is upstream's own `make install`,
  so skipping them at install time would mean patching their Makefile.

Installs 84 `Flat-Remix-*` variants with `gtk-3.0` and `gtk-4.0`. No `gtk-2.0` and no
dangling symlinks. `20240730` is both the latest tag and upstream HEAD.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568460
base-commit: e38863e35dd6558bf6d050f87d90ad8700c6d85e
