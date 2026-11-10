From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] treewide: fix updateScripts that fail on every r-ryantm run
Date: Tue, 10 Nov 2026 03:33:41 +0000
Message-ID: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update bot (r-ryantm) runs `passthru.updateScript` of these packages every cycle, and the script fails every time. Most of them get the default `nix-update-script { }` of `buildPythonPackage` or `buildPecl`, which cannot follow a pinned commit, a local `src`, a source taken from another package or an unsupported forge. One commit per package, only `passthru` changes:

- `flac`: `--url=https://github.com/xiph/flac` (src is a fetchurl from downloads.xiph.org).
- `immich-machine-learning`: `updateScript = null`; version and src come from `immich`, whose script updates both.
- `mpvScripts.youtube-upnext`: `gitUpdater { rev-prefix = "v"; }`; `unstableGitUpdater` aborted on tag `v1.1`.
- `phpExtensions.decimal`: `updateScript = null`; the newest GitHub tag (2.0.2) is not on PECL, where the src comes from.
- `phpExtensions.oci8`: `updateScript = null`; one version and hash per PHP version.
- `python3Packages.gower`, `python3Packages.pylibjpeg-data`: `nix-update-script { extraArgs = [ "--version=branch" ]; }` (pinned commit, no usable tags).
- `python3Packages.onnxruntime`: `updateScript = null`; src is `onnxruntime.dist`.
- `python3Packages.quango`: `updateScript = null`; unsupported forge.
- `python3Packages.waitress-django`: `updateScript = null`; src is local.
- `postgresqlPackages.smlar`: `updateScript = null`; src is a git:// remote with no tags and a date version.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `nix-instantiate` gives the same drvPath for all 11 packages before and after, so nothing rebuilds.
  - [x] `mpvScripts.youtube-upnext`: `maintainers/scripts/update.nix` now succeeds (already at the newest tag).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585891
base-commit: ceaaa75cdc1558f163bdf3badaaae5cc1946c05d
