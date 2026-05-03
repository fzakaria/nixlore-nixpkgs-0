From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Sun, 03 May 2026 23:27:43 +0000
Message-ID: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This rearranges the definitions for the different docfiles so that the default `updateScript`(s) can correctly update their hashes, without conflicting with any of the others or with the main derivation.

I had to split them into separate files and wrap each in `mkDerivation` to make them the shape `gitUpdater` expects, see the commit description for more detail.

I added myself as a maintainer and made a couple small stylistic changes in separate commits, which can be removed as desired.
Feel free to just look at the individual commits.

As of now, I have only tested manual updates with `nix-update python3Packages.pysdl3.docfiles.Linux --use-update-script`, etc. for `Darwin` and `Windows`, as well as ensuring the base derivation one still works and that they don't conflict with each other in any way.

Previous conversation: #511947

## Remaining Work

- [ ] I don't (yet) know how to make sure that the `nixpkgs-review` bot will actually find them and update them automatically, but this is an improvement to the workflow either way.
   - [ ] make sure that if it can find them, it updates correctly (with manual bot runs)

- [ ] Maybe the `pysdl3` derivation should check that the `docfile` has the same version as it in some way, and either throw an error or warning or something?
   That would only be useful if the nixpkgs-review bot doesn't catch the updates.

- [x] Looking at the diff I also included all of the docfiles as attributes in all of the builds.
   These should probably go in `passthru`, and should maybe only be the docs for the platform being built.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/516273
base-commit: b261a7360f1477fc879fb0b207f8ad478477a52f
