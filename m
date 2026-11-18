From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] treewide: fix update bot failures, batch 9 (no rebuilds)
Date: Wed, 18 Nov 2026 18:18:49 +0000
Message-ID: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update bot (r-ryantm) fails on each of these 25 packages at the root, every cycle. One commit per package. Only `passthru.updateScript` changes: no version changes, and every drvPath is the same as on master, so nothing rebuilds.

- `gitUpdater { rev-prefix = "v"; }`: the tags start with `v`, so with the default prefix no tag looks like a version and the script stops. `arp-scan-rs`, `keyscope`, `ob-xf`, `spectre-meltdown-checker`, `wl-kbptr`, `pike` (keeps its `allowedVersions`), `bluez-alsa`; `xkeyboard-config` (prefix `xkeyboard-config-`); `liquidprompt` and `mpvScripts.uosc-danmaku` also get `ignoredVersions` for alpha/beta/rc tags.
- `heidisql`: `allowedVersions` is matched after the prefix is removed, so `v[0-9]*.[0-9]*` matched nothing; now `^[0-9]+\.[0-9]+$`.
- `frugally-deep`: `updateScript = gitUpdater;` was never called ("cannot coerce a set to a string"); now `gitUpdater { rev-prefix = "v"; }`.
- `unstableGitUpdater { tagPrefix = "v"; }`: the nearest tag starts with `v`. `dublin-traceroute`, `evtest-qt`, `mighty-mike`, `nanosaur`, `nanosaur2`, `ophis`, `ripes` (also `tagFormat = "v[0-9]*"`, the nearest tag was the rolling `continuous`).
- `unstableGitUpdater { hardcodeZeroVersion = true; }`: the version is `0-unstable-DATE`, but the nearest tag is not a version. `cerberus`, `cudaPackages.cuco`, `karp`, `emacsPackages.elpaca`, `mpvScripts.mpv-subtitle-lines`, `roddhjav-apparmor-rules`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `nix-instantiate` gives the same drvPath before and after for all 25 packages.
  - [x] Ran each fixed update script: it now finds the right version (it stops at the pin when there is nothing new; for the unstable ones the new rev differs from the pin).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590018
base-commit: 4284f54e11168ae5df7348de57087b10102051df
