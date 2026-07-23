From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] gnome2: drop package set
Date: Thu, 23 Jul 2026 14:52:34 +0000
Message-ID: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #39976. ~~Stacked on top of #544722 just because we found that yesterday, but the first commit can be dropped once that's merged.~~

the `gnome2` package set is an ill-defined mess of packages, many of which depend on gtk 2 (which will likely be removed from Nixpkgs soon, #410814). they seem to have little value, and many of them were archived upstream long ago. there's little reason to keep most of them around. `gtkglext` seems to have a few dependents which had maintainers separately pinged on the gtk 2 tracking issue, so we moved it to the top level to give a moment for it to be removed while we remove the package set here.

see individual commit messages for rationales on each thing.

affected packages outside the set which may have issues:
- `foxtrotgps`: has a hard dependency on libglade. if it should stay, this dependency needs to be removed somehow. cc maintainer: @wucke13
- `verifast`: this seems to have a dependency on the gnome 2 gtksourceview, but builds without it. for now we've removed it from the patching list, but if it breaks something, some workaround should be found. cc maintainer: @thoughtpolice
- `jwm-settings-manager`: has a dependency on `gnome2.GConf`. it seems like this is intended to be used at runtime. we're not super sure of all the things this package does, but it looks like it still has some function even without this. cc maintainer: @romildo
- `planetary_annihilation`: ~~this seems to have a dependency on `gnome2.GConf`. we don't know why, but we're not downloading some unfree game to check. if this is a problem, please find a way to work around the requirement for GConf. no maintainers.~~ we're told that this is very outdated. an outdated, unmaintained package that depends on gtk2 can go bye.

## Things done

- Built on platform:
  - [x] x86_64-linux (whatever wasn't dropped, anyway)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/544888
base-commit: d5f90ed4feccefa515106df405efa4cd2fae3fd3
