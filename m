From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 15:52:23 +0000
Message-ID: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am having issues with this one. Here's what I get when testing:
```shell-session
$ nix-build -A ocamlPackages.frama-c-lannotate
this derivation will be built:
  /nix/store/gy0l46rbk6zammfs1dwxfv7wvjj52gzz-ocaml5.3.0-frama-c-lannotate-0.2.4.drv
building '/nix/store/gy0l46rbk6zammfs1dwxfv7wvjj52gzz-ocaml5.3.0-frama-c-lannotate-0.2.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/lrzfkrw3q18ppb6sf3d6iy0gbb843f3y-lannotate-0.2.4.tar.bz2
source root is lannotate-0.2.4
setting SOURCE_DATE_EPOCH to timestamp 1751891069 of file "lannotate-0.2.4/visibility.mli"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Warning: Cache directories could not be created: Permission denied; disabling
cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
File "share/dune", line 25, characters 16-31:
25 |  (section (site (frama-c share)))
                     ^^^^^^^^^^^^^^^
Error: The package frama-c is not found
error: builder for '/nix/store/gy0l46rbk6zammfs1dwxfv7wvjj52gzz-ocaml5.3.0-frama-c-lannotate-0.2.4.drv' failed with exit code 1;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/lrzfkrw3q18ppb6sf3d6iy0gbb843f3y-lannotate-0.2.4.tar.bz2
       > source root is lannotate-0.2.4
       > setting SOURCE_DATE_EPOCH to timestamp 1751891069 of file "lannotate-0.2.4/visibility.mli"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Warning: Cache directories could not be created: Permission denied; disabling
       > cache
       > Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
       > created
       > File "share/dune", line 25, characters 16-31:
       > 25 |  (section (site (frama-c share)))
       >                      ^^^^^^^^^^^^^^^
       > Error: The package frama-c is not found
       For full logs, run:
         nix-store -l /nix/store/gy0l46rbk6zammfs1dwxfv7wvjj52gzz-ocaml5.3.0-frama-c-lannotate-0.2.4.drv
```
But it is unclear to me how I am supposed to fix it. I don't konw if something is missing in the packaging of `framac` or if I should add something to the packaging here so that it finds the dune-site `frama-c` exposed by `framac`.

cc @stepbrobd, @vbgl and @AllanBlanchard in case you have any idea about it :)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467858
base-commit: 142b4d167c5c664674742a7147c3cc2c6aa696e1
