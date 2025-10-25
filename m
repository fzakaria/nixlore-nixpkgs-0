From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Sat, 25 Oct 2025 20:38:24 +0000
Message-ID: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a stab at this after seeing it, hopefully fixes #444503.

When using `overrideAttrs` on a derivation from `fetchFromGitHub`, attributes like `owner`, `repo`, and  `rev` were lost. This particularly affected derivations using the fetchgit backend (when`leaveDotGit = true`, `fetchSubmodules = true`, etc.).

## Things done
Following the idea from @ConnorBaker to have the fetcher implementation accept variable arguments and pass through those which are not explicitly used:
 1. **fetchgit**: Now accepts `passthru` parameter and arbitrary arguments via `...`, matching fetchzip's behavior
 2. **fetchFromGitHub**: Passes GitHub-specific attributes through `passthru` to ensure they survive `overrideAttrs`

 ## Testing
  Tests passed:
  - `nix-build . -A tests.fetchFromGitHub --no-out-link`
  - `nix-build . -A tests.fetchgit --no-out-link`
  - Custom test showing extremely minimal recreation of `overrideAttrs` issue

     Expand for custom test```nix
  # test.nix
  { pkgs }:

  let
    # Test 1: fetchzip path (default)
    srcZip = pkgs.fetchFromGitHub {
      owner = "NixOS";
      repo = "nix";
      rev = "2.3.16";
      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
    };

    srcZipOverridden = srcZip.overrideAttrs (old: {
      sha256 = "sha256-BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=";
    });

    # Test 2: fetchgit path (with leaveDotGit)
    srcGit = pkgs.fetchFromGitHub {
      owner = "NixOS";
      repo = "nix";
      rev = "2.3.16";
      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
      leaveDotGit = true;
    };

    srcGitOverridden = srcGit.overrideAttrs (old: {
      sha256 = "sha256-BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=";
    });
  in
  {
    fetchzip = {
      before = { inherit (srcZip) owner repo rev; };
      after = {
        owner = srcZipOverridden.owner or "MISSING";
        repo = srcZipOverridden.repo or "MISSING";
        rev = srcZipOverridden.rev or "MISSING";
      };
    };

    fetchgit = {
      before = { inherit (srcGit) owner repo rev; };
      after = {
        owner = srcGitOverridden.owner or "MISSING";
        repo = srcGitOverridden.repo or "MISSING";
        rev = srcGitOverridden.rev or "MISSING";
      };
    };
  }
```
  Before this PR:
  ```
$ nix eval --impure --expr 'import ./test.nix { pkgs = import <nixpkgs> {}; }'
{ fetchgit = { after = { owner = "MISSING"; repo = "MISSING"; rev = "2.3.16"; }; before = { owner = "NixOS"; repo = "nix"; rev = "2.3.16"; }; }; fetchzip = { after = { owner = "MISSING"; repo = "MISSING"; rev = "MISSING"; }; before = { owner ="NixOS"; repo = "nix"; rev = "2.3.16"; }; }; }
```
After this PR:
```
$ nix eval --impure --expr 'import ./test.nix { pkgs = import ./. {}; }'
{ fetchgit = { after = { owner = "NixOS"; repo = "nix"; rev = "2.3.16"; }; before = { owner = "NixOS"; repo = "nix"; rev = "2.3.16"; }; }; fetchzip = { after = { owner = "NixOS"; repo = "nix"; rev = "2.3.16"; }; before = { owner = "NixOS"; repo = "nix"; rev = "2.3.16"; }; }; }
 ```
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md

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
GitHub: https://github.com/NixOS/nixpkgs/pull/455637
base-commit: 14e935be25e395031b5cc7b4b3a0aea2d1f261b4
