From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: enable shared libraries for GHC's wasm interpreter
Date: Tue, 01 Sep 2026 22:05:26 +0000
Message-ID: <558928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558928
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC's wasm target interpreter needs shared Haskell libraries when a Template Haskell splice imports code from another package. Without them, a cross-package splice fails during interactive linking:
```
       > During interactive linking, GHCi couldn't find the following symbol:
       >   closure:makeValue
```
- `generic-builder.nix` enables shared libraries for wasm.
- `generic-builder.nix` prevents the static stdenv adapter from adding `--enable-static` and `--disable-shared` when shared libraries are enabled.
- `common-hadrian.nix` configures GHC when targeting wasm to provide the shared libraries used by its interpreter.

### Alternative considered
An alternative would be setting `hasSharedLibraries = true` for WASI, but that also affects unrelated WASI C and C++ packages. Testing that showed `libcxx` and `hello` failed to build. Scoping the change to Haskell infrastructure avoids those unrelated changes.

### How to test and verify the change

[The test case](https://github.com/ilkecan/ghc-wasm-nix/tree/6fb23cc11d4199808aff7845a1dfa125b3d944a9/checks/shared-libraries) uses two packages, a dependency package exporting `makeValue` and a package whose Template Haskell splice imports it:
```haskell
import Repro.Dependency (makeValue)

value :: String
value = $(makeValue)
```
Create the `nixpkgs-review` checkout:
```sh
nixpkgs-review pr 558928
```
From the resulting review shell, run:
```sh
repro_flake="github:ilkecan/ghc-wasm-nix/6fb23cc11d4199808aff7845a1dfa125b3d944a9"
review_nixpkgs="git+file://$PWD/nixpkgs"
# before
nix build "$repro_flake#shared-libraries-repro" --override-input nixpkgs "$review_nixpkgs?rev=483daeee8c253622f6db7684620f83ceac268e89" --no-link -L
# after
nix build "$repro_flake#shared-libraries-repro" --override-input nixpkgs "$review_nixpkgs" --no-link -L
```
The before command fails during the Template Haskell splice because the dependency shared object is unavailable. The after command succeeds.

The repro uses an externally supplied wasm GHC bindist. A source-built wasm GHC build was attempted[^1] but is currently blocked before reaching Hadrian because the `libffi` and `gmp-static` dependencies fail to build for the WASI target.

[^1]: using `nix build -f . pkgsCross.wasi32.buildPackages.haskell.compiler.ghc9141 -L --print-out-paths`

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/558928
base-commit: 0e43e23a9b4f1cb681b191e5ce51d78fa009da0e
