From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openmpi,mpich,mvapich: pkgconfig fixes
Date: Fri, 13 Nov 2026 14:33:27 +0000
Message-ID: <587707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587707
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All 3 packaged MPI implementations OpenMPI, MVAPICH and MPICH generate pkg-config files upon installation. They are named `ompi.pc`, `mvapich.pc` and `mpich.pc`, respectively. However, our Scalapack build also generates a pkg-config file that reads, e.g.
```
prefix=/nix/store/mwfmwwn7mb2wr7gwdh49vz9x65q0bngg-scalapack-2.2.3
libdir=//nix/store/mwfmwwn7mb2wr7gwdh49vz9x65q0bngg-scalapack-2.2.3/lib

Name: scalapack
Description: SCALAPACK reference implementation
Version: 2.2.3
URL: http://www.netlib.org/scalapack/
Libs: -L -lscalapack
Requires: mpi lapack blas
```
Seemingly, none of our packages ever used scalapack's pkg-config files. As it requires `mpi` and none of our MPI implementations provides `mpi` as pkg-config package, consumers of scalapack that rely on pkg-config would not be able to build. I've noticed this first in tblite's MPI support in https://github.com/NixOS/nixpkgs/pull/585531

This PR adds a symlink for all 3 MPI implementations to ensure mpi.pc exists.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587707
base-commit: 75e4426ae2ace7ce708790ee1fdee9b8c136c394
