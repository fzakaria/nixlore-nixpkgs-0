From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] treewide: fix update bot failures, batch 10 (no rebuilds)
Date: Wed, 18 Nov 2026 20:06:36 +0000
Message-ID: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update bot (r-ryantm) fails on each of these 24 packages at the root, every cycle. One commit per package. Only `passthru.updateScript` changes: no version changes, and every drvPath is the same as on master, so nothing rebuilds.

- `unstableGitUpdater` -> `gitUpdater` (the package is a tagged release, so the bot failed with "Failed to replace source revision"): `labwc-tweaks`, `libimobiledevice`.
- `gitUpdater` -> `unstableGitUpdater` (the package is a commit pin): `gitqlient` (`tagPrefix = "v"`, `tagFormat = "v[0-9]*"`, the repo has a moving `dev-latest` tag), `sweet-nova` (`branch = "nova"`, `hardcodeZeroVersion`), `reversal-icon-theme` (`hardcodeZeroVersion`, no tags).
- nix-update `--url=` with the GitLab API archive URL (src.url is a git URL, so nix-update stopped with "Please specify the version"): `opencomposite`, `typography`, `libsignon-glib` (also `--version-regex`, else it picks the `VERSION_2.1` tag), `neuropil` (also `--version-regex ^neuropil_(...)$`).
- `unstableGitUpdater { hardcodeZeroVersion = true; }` (the version is `0-unstable-DATE`, but the nearest tag became the version label): `ryzen-monitor-ng`, `fido2-manage`, `opendungeons`, `projectm-sdl-cpp`, `scarlett2`.
- `unstableGitUpdater { tagFormat = "[0-9]*"; }`: `owi` (a moving `nightly` tag).
- `gitUpdater { ignoredVersions = ...; }` (a prerelease tag sorts above the release): `ethercat` (-dev), `smap` (-rc), `lutok` (-beta, -rc), `catboost` (rcN), `warzone2100` (alpha, beta, rc), `linuxPackages.tuxedo-drivers` (_rc).
- nix-update `--version-regex` (nix-update does not see -test, -pre or -ci-test as prereleases): `ocsp-server`, `crusader`, `prismlauncher-unwrapped`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `nix-instantiate` gives the same drvPath before and after for all 24 packages.
  - [x] Ran each fixed update script and checked the tags with `git ls-remote --tags`: it now finds the right version.
  - [x] Ran `nixpkgs-review` on this PR (0 packages to build). See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590055
base-commit: ee45d87bfb486df51c4b233a149d562f7778723a
