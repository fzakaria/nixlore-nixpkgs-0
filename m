From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] various: OCaml multiple outputs
Date: Sun, 27 Sep 2026 09:38:00 +0000
Message-ID: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, all ocaml packages in nixpgs (except odoc) have a `lib/ocaml/${ocaml.version}/site-lib` which includes references to every dev dependency of that package as well. Even though it is called "site-lib" this directory is really all the development dependencies for ocaml, and only needed during the build step.

If we move this directory, we can _dramatically_ reduce the size of most ocaml packages.  e.g. the closure of patdiff shrinks from 1.6 GiB to 63.4 MiB. A very significant saving.

#559002 did this change specifically for odoc, but we can actually just do this for all dune_3 build packages by default.

This PR also separates `man` and `doc`. I made this a separate commit and maybe does not belong in this change set.

AI Disclosure: This PR is AI written, but I have reviewed each commit and the PR as a whole carefully and iterated on it. The core change would not have been difficult to write by hand, but the real value here was building all ocamlPackages and identifying which build failures that were caused by this change set vs build failures that were per-exisiting failures. The PR description is 100% written by me, but the commits' descriptions are AI generated.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [X] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567406
base-commit: c667591a836cc52576584e803032fe32c9649fa8
