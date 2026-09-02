From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vikunja-desktop: 2.3.0 -> 2.6.0
Date: Wed, 02 Sep 2026 23:39:16 +0000
Message-ID: <559323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559323
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: [v2.4.0](https://github.com/go-vikunja/vikunja/releases/tag/v2.4.0), [v2.5.0](https://github.com/go-vikunja/vikunja/releases/tag/v2.5.0), [v2.6.0](https://github.com/go-vikunja/vikunja/releases/tag/v2.6.0)

Notable user-facing fixes: the Linux tray icon leak (ghost StatusNotifierItems accumulating on every settings load, fixed upstream in v2.4.0) and the forced re-login on every cold start from the desktop OAuth refresh-token race (fixed in v2.5.0).

`electron-builder-26.15.3.patch` is dropped: v2.6.0 ships electron-builder 26.15.3 in its own lockfile, so the backport is no longer needed.

Rebased onto master after #558648, so the bundled frontend from `vikunja.passthru.frontend` is 2.6.0 as well, matching the desktop shell.

Unrelated to this bump: with `electron` 43.4.1 from master, tray icons do not appear under Waybar ≤ 0.15.0 (Alexays/Waybar#5240, fix pending in Alexays/Waybar#5287); reproduced with a minimal Electron tray script independent of this package.

Disclosure per the automation/AI policy: this update was prepared with the assistance of Claude Code (Claude Fable 5), including this PR summary; I reviewed the diff, and built and ran the result locally. The commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559323
base-commit: 9ed84be80cd555e0db64b9163cd63e9356c4301e
