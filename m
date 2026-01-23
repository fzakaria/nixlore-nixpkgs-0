From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nushell, nushellPlugins: 0.109.1 -> 0.110.0, move from `pkgs/shells` to `pkgs/by-name`
Date: Fri, 23 Jan 2026 08:22:41 +0000
Message-ID: <482961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per discussion in [comment and following](https://github.com/NixOS/nixpkgs/pull/481226#issuecomment-3776636767) we want to use the opportunity of a version update to move nushell and its plugins from `pkgs/shells` to `pkgs/by-name` in order to make the packages `merge-bot eligible` since the respectiv PRs already get opened by @r-ryantm.

Note: #482538 attempts to gather plugins in `pkgs/sets`, as this structure is intended to be the future way of handling things, but this also requires changes to the merge-bot which is unforseeable, when this might happen, so we want to do the above move first to improve on the freshness of nushell and its plugins.

Updates
- nushell: 0.109.1 -> 0.110.0
and the following plugins
- desktop_notifications: 0.108.0
- hcl: 0.108.0 -> 0.110.0
- highlights: 1.4.10+0.108.0 -> 1.4.12+0.110.0
- semver: 0.11.8 -> 0.11.10
- skim: 0.20.1 -> 0.22.0

Supersedes:
#481226
#480011
#467479
#466499
#466454
#466500

Mentioning the followng init PRs as a heads up for this upcoming change:
#484945
#484947
#420874
#420247
#420202
#350587
#350416
#343036
#254250
*Note:* to adjust the init PR to the here proposed structure you need to:
- move your plugin package definition from `pkgs/shells/nushell/nushellPlugins/<plugin-name>.nix` to `pkgs/by-name/nu/nushell-plugin-<plugin-name>/package.nix`
- add an entry `<plugiin-name> = callPackage ../by-name/nu/nushell-plugin-<plugin-name>/package.nix { };` in `pkgs/top-level/all-packages.nix` at the `nushellPlugins` section (currently at line `9380`)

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/482961
base-commit: 63ef445a619bf26c794ee53a07a02619944aa3c8
