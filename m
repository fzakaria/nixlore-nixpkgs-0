From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] scenefx: split into scenefx_0_4 and scenefx_0_5, update mango and swayfx
Date: Thu, 09 Jul 2026 12:27:00 +0000
Message-ID: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split `scenefx` into `scenefx_0_4` (0.4.1) and `scenefx_0_5` (0.5), so `swayfx-unwrapped` and `mango` can each use the version they need
 Changelog for 0.5: https://github.com/wlrfx/scenefx/releases/tag/0.5

`scenefx_0_5` switches to `wlroots_0_20` (required by upstream `0.5`), and adds a new build input, `lcms2` (required by upstream for color management support). `scenefx_0_4` keeps `wlroots_0_19` unchanged

`mango` is bumped to `0.15.5` and now uses `scenefx_0_5` (and `wlroots_0_20`). Changelog: https://github.com/mangowm/mango/releases/tag/0.15.5

`swayfx-unwrapped` now uses `scenefx_0_4` instead of the old unversioned `scenefx` attribute

Also adds `swarsel` and `yvnth` (myself) as maintainers of `scenefx`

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
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/539969
base-commit: 4076bf849505b985686e086c40d59e80fb7d9442
