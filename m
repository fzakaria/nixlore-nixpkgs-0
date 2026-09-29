From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] numix-solarized-gtk-theme: reinit at 20230408
Date: Tue, 29 Sep 2026 22:20:57 +0000
Message-ID: <568405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568405
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinit `numix-solarized-gtk-theme`, dropped in #544598 along with `gtk-engine-murrine`.

As with the other themes reinstated after that PR (#553074, #549215, #547790),
`gtk-engine-murrine` was only ever in `propagatedUserEnvPkgs`. It is a GTK2 renderer, so
only the GTK2 theme depended on it; the GTK3/3.20 themes are sassc-built CSS plus a
gresource bundle and need no engine.

Changes from the removed expression:

- `gtk-engine-murrine` dropped.
- `scripts/utils.sh` no longer copies `gtk-2.0` into the installed themes.
- `HOME` is set during install, since inkscape writes to its profile directory while
  rendering assets.
- `__structuredAttrs`, `strictDeps`, `tag` instead of `rev`, and `--replace-fail`.
- The `preInstall` block that set a writable `HOME` is gone. Its comment claimed inkscape
  needs a writable profile directory while rendering assets; that is not the case here -
  the build succeeds with no writable `HOME` at all and still renders all 76 PNGs per
  theme.
- Added myself as maintainer. The previous maintainer `offline` is no longer in
  `maintainers/maintainer-list.nix`, so that entry is not carried over.

Dependencies are otherwise unchanged: `inkscape` here really is used, by
`scripts/render-assets.sh`, which the Makefile calls for every theme.

**Disclosure:** upstream is explicitly unmaintained. The tagged `20230408` commit is also
current `HEAD`, and is the commit that added the maintenance notice to the README, so
there is no newer revision to bump to. The theme itself is static CSS and assets, and it
builds and works fine; I use it and am signing up to maintain it here. Flagging it up
front in case that changes the calculus for reviewers.

Output contains all 18 variants under `share/themes/NumixSolarized*` plus
`NumixStandard`, each with `gtk-3.0` and `gtk-3.20`, and no `gtk-2.0`. I checked that the
inkscape-rendered PNG assets are actually present (76 per theme), because
`render-assets.sh` redirects inkscape's stderr and always exits 0, so a rendering failure
would otherwise pass silently.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568405
base-commit: c7d46bae585bf47b6b4d693a68eeea2acf254687
