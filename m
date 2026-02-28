From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/46] [Backport release-25.11] Gnome updates 2026-02-14
Date: Sat, 28 Feb 2026 22:04:15 +0000
Message-ID: <495324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495324
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR combines the backports of the following PRs with Gnome updates that have been merged to master, but not to stable. The listed backports could also be merged before this PR is or alternatively closed in favor of this one, since it includes all the changes at once, but therefore is also a little more convoluted.
Anyway, here are the PRs in chronological order:

- https://github.com/NixOS/nixpkgs/pull/496917
- https://github.com/NixOS/nixpkgs/pull/490335
- https://github.com/NixOS/nixpkgs/pull/485635
	- https://github.com/NixOS/nixpkgs/pull/505099
- https://github.com/NixOS/nixpkgs/pull/483366
	- https://github.com/NixOS/nixpkgs/pull/488388
- https://github.com/NixOS/nixpkgs/pull/479713
	- https://github.com/NixOS/nixpkgs/pull/504985
- https://github.com/NixOS/nixpkgs/pull/477182
	- https://github.com/NixOS/nixpkgs/pull/504982
- https://github.com/NixOS/nixpkgs/pull/475083
	- https://github.com/NixOS/nixpkgs/pull/504998
- https://github.com/NixOS/nixpkgs/pull/467517
	- https://github.com/NixOS/nixpkgs/pull/504983

Also includes
- https://github.com/NixOS/nixpkgs/pull/485764
	- https://github.com/NixOS/nixpkgs/pull/504990
- https://github.com/NixOS/nixpkgs/pull/482791
	- https://github.com/NixOS/nixpkgs/pull/504989
- https://github.com/NixOS/nixpkgs/pull/476875
	- https://github.com/NixOS/nixpkgs/pull/504987

I could cherry-pick everything cleanly, except for `libglycin` from the latest 2026-02-14 updates, since much has changed for the package (see history: https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/li/libglycin/package.nix) and since this commit: https://github.com/NixOS/nixpkgs/commit/df85a0ca0208cde603ecca36e26a57ff27d541b7 libglycin uses the gnome tarball as source instead of the gitlab.
I thought, backporting this change is not the idea of unstable/stable branch, and therefore I just updated the version with my own commit. Looking forward to feedback on this! Using nixpkgs-review I was able to build libglycin and loupe (which uses libglycin as a dependency) and tested its functionality, so it does work.

## Things done

- Built on platform:
  - [x] x86_64-linux
=> only partly, see below
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
=> only of gnome papers and loupe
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495324
base-commit: 0d9a914c27bd7c966f984bafc2edfdd80ef2f90a
