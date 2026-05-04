From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] intel-oneapi-toolkit: init at 2026.0.0.198, replace intel-oneapi.{base,hpc}
Date: Mon, 04 May 2026 22:41:55 +0000
Message-ID: <516662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intel recently unified their Intel oneAPI Base toolkit and HPC toolkit.
The build process is the same as before, just that there is now only one.

Changes:
- point base toolkit at the new unified one, drop HPC version
- add deprecation aliases for both
- move everything over to `by-name`, now that the sub-attribute trickery is no longer required
- inline the toolkit definition into the package, now that it no longer needs to build two same-ish packages

The diff looks big, but most of it is just shuffling around code that's already there. I split it into a handful of commits to make it a bit easier to parse through.

To run tests: `NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#intel-oneapi-toolkit.tests.{mkl-libs,all-binaries-run,sycl-compile,headers-available,c-compile,openmp-compile}`

Currently based on top of #512223 (rebased onto latest master) to avoid merge conflicts.
Gonna unmark draft as soon as that is merged, but it's ready for review as-is

cc @balsoft

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/516662
base-commit: c858d987308dbf21286e778b692b5a1143b16259
