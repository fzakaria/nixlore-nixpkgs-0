From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stdenv/problems: add problems.removalTreewide for large-scale removals
Date: Wed, 02 Dec 2026 14:37:51 +0000
Message-ID: <596644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596644
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-6513873549 and surrounding discussions for far more context.

many large-scale removals (e.g. pcre, fuse2, gtk2) require changes to many many packages, which are too much for one or a few contributors to triage, as the `removal` kind currently requires. in practice, this leads to users either getting no notification for breakage, or misuse of other systems (see the current abuse of `problems.broken` for gtk2). this initializes a `removalTreewide` kind which is allowed for use in nixpkgs for this style of migration, while the existing `removal` kind still requires full marking of dependents.

this is not an ideal solution, as one would hope we would only ever need to contact package maintainers for these changes. however, maintainers are not always responsive or listed at all, and evaluation warnings are the best mechanism we have at present for surfacing these issues to the users who are most likely to be affected.

honestly we're still not *super* convinced that disallowing regular `removal` in nixpkgs makes sense, but we also don't feel strongly; we just want *something* that will work for nixpkgs use cases.

unsure how to better write tests here, but feel free to give suggestions. tested by replacing `problems.broken` with `problems.removalTreewide` in `pkgs/by-name/gt/gtk2/package.nix`.

cc @mweinelt @dotlambda @Sigmanificient as folks who've dealt with this before and just to put this on y'all's radars (no need for any action from y'all)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (`tests.problems`, `tests.stdenv`)
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596644
base-commit: 0440a840ece4e3fbc07f7a1fa844b6e51890b254
