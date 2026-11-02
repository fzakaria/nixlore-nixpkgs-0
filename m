From: "CedricLE-ROY" <CedricLE-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions.dash-to-dock: make Dbusmenu typelib available
Date: Mon, 02 Nov 2026 16:21:57 +0000
Message-ID: <582299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582299
X-GitHub-Login: CedricLE-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Effect for users: dock icon quicklists are reduced.

This prepends `${libdbusmenu}/lib/girepository-1.0` to the GI search path at the top of `dbusmenuUtils.js`, the same technique already used in this file for `copyous@boerdereinar.dev`.

Verification:
- Built `gnomeExtensions.dash-to-dock` (110) on this branch; the two lines are at the top of `dbusmenuUtils.js` and the referenced directory contains `Dbusmenu-0.4.typelib`.
- An equivalent override (same `sed`, applied in `postInstall`) has been running on our NixOS 26.05 workstations (dash-to-dock 105, GNOME Shell 50.5). In a NixOS VM test of a GNOME session that checks the journal for extension errors, the message above is present without the fix and gone with it.

AI disclosure: I used Claude Code (Claude Opus 5.5) to investigate the issue, draft the change, the commit message, and this description. I reviewed and tested everything myself, and the commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582299
base-commit: 4495c0820ba48d0792b518e6d9928ffe66cffb53
