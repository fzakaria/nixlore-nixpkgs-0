From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] wayfire: 0.9.0 -> 0.10.0
Date: Sun, 09 Nov 2025 13:42:21 +0000
Message-ID: <460056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460056
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated Wayfire and all plugins to the 0.10.x compatible version.

Unfortunately this meant removing both `wayfirePlugins.windecor` and `wayfirePlugins.wwp-switcher` as they seem to be no longer maintained.

To simplify future maintenance I've removed `wayfirePlugins.focus-request` and `wayfirePlugins.wayfire-shadows` since they are now included as submodules in `wayfirePlugins.wayfire-plugins-extra` and should thus always be pinned to a commit that's compatible with the current Wayfire version..
If one wishes to build `wayfirePlugins.wayfire-plugins-extra` without a specific submodule they can be individually disabled, for example with `wayfirePlugins.wayfire-plugins-extra.override { withFocusRequestPlugin = false; }`.

I've done basic tests of all the included plugin packages to make sure that they work when included in Wayfire.
Apart from that I've also been using Wayfire 0.10.0 for the past 2.5 months with my own Flake and didn't notice any issues.

Outstanding question on my side would be if we need release notes for this?
it's probably too late for NixOS 25.11 now, but I'd like to add at least a line [nixos/doc/manual/release-notes/2605.section.md](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/2605.section.md) (which doesn't exist yet).

Closes #439031
Closes #439439

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/460056
base-commit: 2ae4ee655c7a870a24ee16d8e82a6e495c5a818b
