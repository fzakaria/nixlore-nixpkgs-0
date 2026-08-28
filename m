From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Fri, 28 Aug 2026 13:24:56 +0000
Message-ID: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing my work on porting RFC127 defined problems from the old attrs.meta world. This is a follow-up to #556367 and lays some groundwork to continue #545234.

The idea is to have the `meta` attributes in the final derivation always reflect what has been determined (either by automatic problems or by manually setting a field). Right now we have two implementations of `meta.broken` checks. One of them is in the `check-meta.nix` file and the other is in the `problems.nix` implementation. By leaning onto the `problems.nix` implementation as part of the `commonMeta` function we can reduce the duplication back to one canonical implementation. IMO this is an approach that should also be taken for further checks that get moved as we don't want a drift in that logic.

While talking through this idea it became apparent that `problems.nix` should probably only be the data layer for all the problems and the handler code should take care of the escape hatches (e.g. checking env vars).

Opening as a draft for now as this will require some further work and testing before I'm confident.

The other PRs (notably #545234) will be rebased/rewritten to match the outcome of this.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/557381
base-commit: 155418aec78d3c93dd91060d956290f1ebb89c35
