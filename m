From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/6]_openrgb:_0.9_=E2=86=92_1.0rc2?=
Date: Mon, 05 Jan 2026 16:08:33 +0000
Message-ID: <477198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### openrgb: kdePackages → qt6Packages

As suggested by @SuperSandro2000 in https://github.com/NixOS/nixpkgs/pull/450962#discussion_r2644746266

> `kdePackages` is not meant to be used as a proxy for `qt6Packages`.

### openrgb: 0.9 → 1.0rc2

Supersedes and closes https://github.com/NixOS/nixpkgs/pull/381881
Fixes https://github.com/NixOS/nixpkgs/issues/464950

Note that https://github.com/NixOS/nixpkgs/pull/381881 was initially [blocked](https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1975795740) by the previous openrgb maintainer, because a year ago it seemed that 1.0 would get an imminent stable release. Since then, we've gotten a second release candidate and a new Nixpkgs maintainer. See also: the [1.0 Roadmap](https://gitlab.com/CalcProgrammer1/OpenRGB/-/issues/3628) and a ["release request"](https://gitlab.com/CalcProgrammer1/OpenRGB/-/issues/4612) (10months ago). The prior PR has also grown stale with conflicts and other divergence against master; therefore I'm opening a fresh PR rather than reviewing or rebasing the previous one.

### Systemd service

OpenRGB 1.0rc2 now installs a systemd service file at `$out/lib/systemd/system/openrgb.service`:
```ini
[Unit]
Description=OpenRGB SDK Server
After=network.target lm_sensors.service

[Service]
ExecStart=/nix/store/nxsmrn69g907hvdf3vg9k6ai425r4zlz-openrgb-1.0rc2/bin/openrgb --server
Restart=always

[Install]
WantedBy=multi-user.target
```
The NixOS module still defines its own unit to preserve option handling and NixOS-specific behavior. However, I've aligned it with upstream by adding `lm_sensors.service` to `after` and matching the upstream unit `description`.

`after` ignores missing units, so this is a no-op on systems without a `lm_sensors` service but improves startup ordering when it _is_ present.

In a separate commit, I also cleaned up the `ExecStart` definition using `lib.escapeShellArgs`. This avoids the need for ad hoc `toString` and `escapeShellArg` usage.

### coreutils

I initially assumed the `chmod` patch could be dropped because `build-udev-rules.sh` now invokes `chmod` via `/usr/bin/env`, and `stdenv` provides `coreutils` on the `PATH`.

However, `build-udev-rules.sh` is used to _generate_ `$out/lib/udev/rules.d/60-openrgb.rules`, and the literal `/usr/bin/env chmod` gets embedded into the resulting udev rules file. When installing as a "udev rules package", NixOS requires absolute store paths; so relying on `/usr/bin/env` is invalid.

Therefore, I've restored the patch and updated it to replace `/usr/bin/env chmod` instead of `/bin/chmod`. I've verified `result/lib/udev/rules.d/60-openrgb.rules` doesn't contain `/usr/bin/env` and added an `installCheckPhase` assertion in a separate commit.

### Changelog

- https://codeberg.org/OpenRGB/OpenRGB/releases/tag/release_candidate_1.0rc1
  > Plugin API has been updated to API version 4 so until the official 1.0 release, use the latest pipeline builds of the plugins.

- https://codeberg.org/OpenRGB/OpenRGB/releases/tag/release_candidate_1.0rc2
  > There have been some upgrades to the user interface since 1.0rc1 and some additional device support and fixes.
  > The plugin interface and SDK version remain the same as 1.0rc1, so plugins that worked with 1.0rc1 should work with 1.0rc2 as well.

### `withPlugins`

The preprocessor define `OPENRGB_EXTRA_PLUGIN_DIRECTORY` has essentially been renamed to `OPENRGB_SYSTEM_PLUGIN_DIRECTORY` (defaults to `$PREFIX/lib/openrgb/plugins`).

Additionally, the path at which plugins install themselves has changed from `$PREFIX/lib` to `$PREFIX/lib/openrgb/plugins`.

We _could_ continue to implement `withPlugins` as an `overrideAttrs` and install the "plugins dir" at `$out/lib/openrgb/plugins`. However, this approach causes unnecessary rebuilds.

Instead, I've added a patch that checks for an **environment variable** defining an additional system plugins directory, allowing us to implement `withPlugins` as a wrapper that sets this environment variable.

This new approach means openrgb no longer needs to be recompiled when adding plugins.

### Release notes

I've added a "notable changes" release note to highlight Plugin API v4 and its possible plugin incompatibilities.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477198
base-commit: c3d0ffc1db33fdfb1d160925a34b08f04dd7398c
