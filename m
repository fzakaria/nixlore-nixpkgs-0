From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pharo: 10.3.4+3.884643b -> 10.3.13
Date: Sun, 08 Nov 2026 03:11:30 +0000
Message-ID: <584815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584815
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the Pharo VM from 10.3.4+3.884643b to 10.3.13, the latest stable release, and removes a few workarounds that are no longer needed.

Changelog: https://github.com/pharo-project/pharo-vm/releases/tag/v10.3.13

The package only builds the vm, meaning the `pharo` binary, not the pharo image or ide, so the version here is the vm version and not the pharo 14.0.0 that repology/wikidata reports. that mismatch is why nixpkgs-update kept failing: it tried to bump to 14.0.0, the url never existed and the source fetch failed.

Changes:
- Version is now just 10.3.13, the build suffix `+0.b3d41c1` lives in the src url as a `commit` variable instead of making the version look horrible in nix search
- Added `versionCheckHook`
- Added a small `passthru.updateScript` that bumps the version, the commit in the url and the hash, only looking at v10.3.* tags so it doesn't jump to other series. `gitUpdater` doesn't fit since the url embeds the tag commit
- Dropped `-Wno-incompatible-pointer-types`, it builds fine without it
- Dropped the `preBuild` that created version.info, not needed anymore and `pharo --version` still reports the right version
- Changelog now points to the pharo-vm release tag instead of the generic pharo releases page
- Add myself as maintainer, the package had none
## Things done
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584815
base-commit: e81bf3c12f101fc514dc29612d1c148436cb2bf4
