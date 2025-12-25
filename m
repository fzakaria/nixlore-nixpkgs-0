From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/60] [WIP draft] haskellPackages.reanimate: minimal patches to unbreak and work with latest GHC versions
Date: Thu, 25 Dec 2025 18:56:26 +0000
Message-ID: <474176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474176
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Reanimate stopped being actively maintained around GHC 9.2-4, so I needed to update some dependencies. I also needed to change the test suite to support Nix builds.

### reanimate-svg

[Patches PR](https://github.com/reanimate/reanimate-svg/pull/48). I also added a few tools needed for the testsuite to run on Nix as [discussed in an old PR](https://github.com/NixOS/nixpkgs/pull/178511):

- `librsvg` is needed to render SVG -> PNG
- `pango` is needed for font support
- `freefonts_ttf` is needed to bold font, otherwise you get tests that work in an impure build but fail in Nix

### geojson

Jailbroke; as discussed in my [previous PR](https://github.com/NixOS/nixpkgs/pull/472728) the relevant bounds have already been bumped upstream. Also, the testsuite works now, so I re-enabled tests.

### reanimate

- Built on platform:
  - [X] x86_64-linux (wsl2)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable: (not applicable)
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [X] Module update: when the change is significant. (Maybe? A few deprecations)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/474176
base-commit: a3a2ddee4adfb361bdfe2e915c7e85c2e71cfc5f
