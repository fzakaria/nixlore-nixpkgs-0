From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 13:03:38 +0000
Message-ID: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This script populates `excluded.yaml`, which allows hackage2nix to skip generating expressions for many old packages.

The script uses a very simple logic right now. Any packages that is both broken and has not been updated for 5 years on hackage, is filtered out entirely. An exception is made for packages which are listed in the current Stackage snapshot as well - these are kept, otherwise hackage2nix will complain, because it can't deal with the constraints on these packages.

This does not look at reverse dependencies, so will very likely in changes to hackage-packages.nix, where some packages that are still left in the set are passed `null` for their removed dependencies\*. I'd argue that this is not a problem per se: These packages were transitively broken before and would now fail to build because of *missing* dependencies if anyone tried to resurrect them. As part of fixing these packages, the contributor would have to fix that dependency anyway, they'd now need to remove it from the exclusion list to do so.

Not considering reverse dependencies makes the logic considerably simpler.

Another thing this does not consider is when an already excluded package is resurrected on hackage, i.e. gets a new upload. This is left out for now on purpose - should we hit these cases more often, we can still write a script to automate removal from this list as well.

Only works with cabal2nix-unstable pointing at https://github.com/NixOS/cabal2nix/pull/667.

\* The affected packages were marked broken again in a second commit.

Some stats:
- 7932 broken packages removed
- 298,823 lines removed (40% of hackage-packages.nix)
- 7.1 MB repo size reduction (hackage-packages.nix: 16MB -> 8.9MB)

cc @emilazy for the diffstat - and the fun!

## Things done

- [x] Still need to understand rebuilds. Should be 0 now, except the package list.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/441204
base-commit: a2b056bb250f5e866ff89bdf0b850f7d5467197c
