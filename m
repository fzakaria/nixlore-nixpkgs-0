From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpiCheckPhaseHook: don't clobber $version with mpichversion output
Date: Wed, 02 Dec 2026 15:24:54 +0000
Message-ID: <596668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596668
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `mpiCheckPhaseHook/mpi-check-hook.sh` uses a global `version` variable. This replaces `version` set by the MPICH and MVAPICH derivations. `pythonMetadataCheckPhase`, added 2026-06, compares `v4.1.2` against the full MPICH banner and fails, breaking MPICH tests on many python downstream users (e.g. [firedrake](https://github.com/NixOS/nixpkgs/pull/596447)) and mpi4py.

This PR switches to using local version (renamed to `mpiVersion`) and `mpiType` variables. No other packages rely on those variables. With this PR, I could build `mpi4py` and, with the [firedrake fix](https://github.com/NixOS/nixpkgs/pull/596447) applied, could run `firedrake.tests.mpich`.

As this code has a number of downstream users, I am targeting staging instead of master.

This PR was assisted by Claude Code (Claude Opus 5.5). I read all code and wrote the commit message and this text myself.

## Things done

I have `nixpkgs-review` running against `master` and will post the results in a comment once it is done.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596668
base-commit: a8b7e705bdda031ef8c582ddf7d41988c48bd0c6
