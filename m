From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] minimal-bootstrap: separate musl tools from runtime
Date: Sun, 20 Sep 2026 17:38:19 +0000
Message-ID: <565293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565293
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split minimal-bootstrap musl's `musl-gcc` and `ldd` into a separate `bin` outputs  so the libc runtime does not retain the bootstrap bash.

Also remove header regen tools from both bootstrap GCC 15 builds, which we already do in ordinary Nixpkgs GCC cleanup anyway, so no longer retain build-time bash and sed.

Measured x86_64-linux closures:

| Output | Before | After | % |
|---|---|--|---|
| musl | 26,260,440 | 4,011,416 | -84.72% |
| musl GCC | 174,319,520 | 150,939,648 | -13.41% |
| glibc-targeting GCC | 337,062,696 | 313,478,976 | -7.00% |

## How to reproduce

From the PR checkout on x86_64-linux:
```ShellSession
$ nix-build https://github.com/NixOS/nixpkgs/archive/05f5a3586fcfef2d183a9fedcb41b7be84aac600.tar.gz -A minimal-bootstrap.gcc-glibc -o before
$ nix-build . -A minimal-bootstrap.gcc-glibc -o after
$ nix path-info --closure-size ./before ./after
```
Also tested minimal bootstrap tests and stdenv
```ShellSession
$ nix-build . -A minimal-bootstrap.tests.full --no-out-link
$ nix-build . -A stdenv.cc -A stdenv --no-out-link
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/565293
base-commit: 05f5a3586fcfef2d183a9fedcb41b7be84aac600
