From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] treewide: fix more updateScripts that fail on every r-ryantm run
Date: Tue, 10 Nov 2026 05:35:05 +0000
Message-ID: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update bot (r-ryantm) runs `passthru.updateScript` of these packages every cycle, and the script fails every time. One commit per package, only `passthru` changes (plus the shared helper of the gauge plugins):

- `gaugePlugins.html-report`: `make-gauge-plugin.nix` wrote `data.json` to the old `pkgs/development/tools/gauge/plugins/` directory (`mv: cannot move ... No such file or directory`); it now uses `pkgs/by-name/ga/gauge/plugins/`.
- `lessc`: `gitUpdater { rev-prefix = "v"; ignoredVersions = "alpha"; }`; `nix-update` aborted because the newest tag is `v5.0.0-alpha.17`.
- `blockattack`: `gitUpdater { rev-prefix = "v"; }`; no tag starts with a digit, so the script exited on an empty list.
- `slstatus`: `gitUpdater { url = "https://git.suckless.org/slstatus"; }`; src is a fetchzip from dl.suckless.org, which is not a git remote.
- `canokey-qemu`, `python3Packages.amaranth-boards`: `unstableGitUpdater { hardcodeZeroVersion = true; }`; the last tag is `v1` / `v0.0.21`, which does not start with a digit.
- `gz-math`: `--version-regex=^gz-math\d+_(\d+\.\d+\.\d+)$`; the old regex also captured the major (`9_9.3.0`), which made the src tag `gz-math9_9_9.3.0`.
- `kotlin-cli`: `--version-regex=^v(\d+\.\d+\.\d+)$`; the newest tag of the repository is a personal branch-like tag, which became the version and gave a 404.
- `libselinux`: `gitUpdater` on the SELinuxProject/selinux tags (`allowedVersions` skips release candidates and the old date tags); the newest tags were only `3.12-rc1` of several components, so `nix-update` found no match for its regex.
- `serd`: the script looked for a link on the drobilla.net category page, which no longer has one; it now reads the newest `serd-*.tar.xz` from download.drobilla.net.
- `python3Packages.maxcube-api`: `gitUpdater { rev-prefix = "V"; }` (the tag is `V${version}`).
- `python3Packages.fluent-runtime`: `gitUpdater { rev-prefix = "fluent.runtime@"; }` (monorepo tags).
- `python3Packages.ward`: `gitUpdater { rev-prefix = "release/"; }` (tags are `release/<version>`, the src URL-encodes the slash).
- `python3Packages.molbar`: `gitUpdater { rev-prefix = "release_v"; ignoredVersions = "rc"; }`; src is a git.rwth-aachen.de fetchgit, which `nix-update` cannot query.
- `python3Packages.pybbox`: `--version=unstable`; every upstream release is an alpha.
- `vscode-extensions.vscode-icons-team.vscode-icons`: `attrPath` pointed at `vscode-extensions.kilocode.kilo-kode.vsix` (copy and paste); it now points at its own `vsix`.
- `corundum`: `updateScript = null`; last release in 2019, requires bundler ~> 1.10, so `bundlerUpdateScript` fails.
- `python3Packages.bahttext`: `updateScript = null`; upstream has no tags and no commits since 2020.
- `python3Packages.opencv-python-headless`, `scan-build-py`, `python3Packages.home-assistant-chip-core`: `updateScript = null`; version and src come from `opencv4`, `clang-unwrapped` and `home-assistant-chip-wheels`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `nix-instantiate` gives the same drvPath for all 21 packages before and after, so nothing rebuilds.
  - [x] The `gitUpdater` tag choice picks the version already in nixpkgs for lessc, blockattack, libselinux, python3Packages.molbar, python3Packages.ward, python3Packages.maxcube-api, python3Packages.fluent-runtime and slstatus; the new serd lookup returns 0.32.10.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585926
base-commit: 71ad73686529241ebd54c7aaba7b2662247f80aa
