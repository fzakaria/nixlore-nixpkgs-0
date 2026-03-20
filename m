From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskell: Split GHC and Haskell libs into separate outputs
Date: Fri, 20 Mar 2026 16:19:33 +0000
Message-ID: <501668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501668
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We (https://github.com/MercuryTechnologies/) are using nixpkgs in a very large (~16k modules) Haskell code base. Currently we are migrating from Cabal to a scalable build system (buck2) which supports remote execution.

As you might imagine this poses a few challenges, for example we need to make all required nix dependencies available on the remote executor.

One possible way of doing that is to use a Docker image which is used by the remote system in order to run actions remotely.

We are looking into different alternative solutions as well, but in general we need to reduce the size of the runtime closure in order to reduce the overhead of downloading / handling gigabtyes of data.

For instance, one use case for remote execution is running tests. The tests are not build statically, but require dynamic Haskell libraries to run.

Including the required libraries in the Docker image using the dockerTools currently ways in at around 15 GiB.

Looking into the things included in the image, I noticed that haddock html files are part of it. The static archives are part of the image as well.

The reason the docs are included is that these are referenced from the package db file. So, as a first step I moved that out into the `dev` output. This reduces the size of the resulting Docker image to just under 10 GiB.

Eventually, I really would like to separate runtime and development dependencies for Haskell packages. I see that almost all Haskell binary is built statically, which is probably only done because using dynamic Haskell libraries would result in a huge runtime closure for those packages.

I'd like to propose to split Haskell packages (probably not just the libraries) into runtime dependencies and development dependencies for this reason.

This PR changes this for libraries:

`out` -- only contains the `.so`
`dev` -- contains `.hi`, `.hie`, `.a` and package config / db

GHC itself has been split up into these outputs:

`out` -- contains the GHC compiler, static libraries, .hi files and the package DB
`lib` -- contains only the shared libraries (minus debug, see below)
`debug` -- contains the debug versions of the RTS shared library

(I know, this is not very consistent, and I tried to use a `dev` output for GHC too but ran into issues due to some automatic configure flags being applied and things moving around)

I have build hlint with enableSharedExecutables and the closure size went down from 4.28 GiB to 3.08 GiB. This is still very large since it depends on the compiler package which ways in at around 2.94 GiB (including ghc-doc). I would like to split this package as well.

I also build amazonka-core which is a large Haskell library and has many dependencies, just to see that it works.

Splitting up those packages would have the benefit for us that we could track these in our buck2 build in a much more fine-grained manner.

Maybe this has been attempted before? I couldn't find anything related...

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
GitHub: https://github.com/NixOS/nixpkgs/pull/501668
base-commit: fd9ed228ccbd593bc729dc355513318b17f79a1a
