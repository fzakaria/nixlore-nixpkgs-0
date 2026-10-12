From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gershwin-system: remove from nixpkgs
Date: Mon, 12 Oct 2026 20:59:28 +0000
Message-ID: <573368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573368
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR removes the gershwin system package from nixpkgs.

This was a part of an attempt to package up the [gershwin desktop ](https://github.com/gershwin-desktop )for nixpkgs, and this was a fairly trivial part of the system to try and port in.

Unfortunately, I've abandoned this effort because I think the lift is just too large and impractical at this time.

According to the [gershwin-developer](https://github.com/gershwin-desktop/gershwin-developer/tree/main/Library/Patches) package (which holds a number of patches to the build tools required to make gershwin), we'd need to port and pin several gnustep libs at a very specific commit, while ALSO patching these libs twice. Once so it can work with gershwin's custom ecosystem, and another time so it can work with nixpkgs (see pretty much any gnustep package in nixpkgs as an example, but especially [gnustep-make](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/gn/gnustep-make/package.nix#L42), which has a few internal hooks and a patch required to get it to work with nix).

I've set up an out-of-nixpkgs attempt to package gershwin desktop using flakes which has proven more successful so far because I can define multiple layers of patches and package pins that are compatible with one another (https://codeberg.org/abmurrow/gershwin-nix). This is not currently possible to make using nixpkgs alone.

**tl;dr**
I think it makes sense to remove this complexity from nixpkgs for the timebeing. This package serves no other purpose other than to support gershwin, which, at this point, I think makes more sense to implement as a flake because of several layers of complex patching and package pins.

This PR was not created with the use of AI or LLM tools.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573368
base-commit: 218414d9075dc7d1bdf7f840e11869319b50e0df
