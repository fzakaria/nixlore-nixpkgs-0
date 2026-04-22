From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] cmake: setup-hooks.sh: add unit tests and optionally populate flag variables without executing cmake
Date: Wed, 22 Apr 2026 17:33:53 +0000
Message-ID: <512469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512469
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces an option `dontExecuteCMake` for `cmakeConfigurePhase` provided by `cmake`'s main setup hook.

When set to `1` (from the Nix Language `true`), `cmakeConfigurePhase` will omit the actual `cmake` configuring execution, but both `cmakeEntries` and `cmakeFlags` will still be populated, padded by defult values.

Setting `dontExecuteCMake` as `1` also defauts `separateCMakeEntries` to `1`, dropping the compatibility behaviour of filling `cmakeFlags` with D-flags from `cmakeEntries`.

Using such variable, this PR also provides `cmake/tests/test-setup-hook.nix` (attached to `pkgs` as `cmake.passthru.tests.setup-hook-tests`) for unit-testing `cmake/setup-hook.sh`.

Additionally, developers can build `test-setup-hook.nix` without lengthy rebuilds by
```sh
nix-build --no-out-link pkgs/by-name/cm/cmake/test/test-setup-hook.nix --arg pkgs "import <nixpkgs> { }" --arg lib "import <nixpkgs/lib>" cmakeFlags-structured-jq
```
or
```sh
nix build --no-link -L -f pkgs/by-name/cm/cmake/tests/test-setup-hook.nix --arg lib "import <nixpkgs/lib>" --arg pkgs "import <nixpkgs> { }"
```
Closes #296551

This PR depends on
- #442017

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/512469
base-commit: e3e1a8537f21a4f24b8c169943cec4a69cc678ed
