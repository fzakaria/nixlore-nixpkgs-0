From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell.generic-builder: support GHC's wasm interpreter
Date: Sun, 16 Aug 2026 19:18:41 +0000
Message-ID: <553410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553410
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC's wasm backend provides an external interpreter that runs under Node.js. Adjust the Haskell builder for it:

- Do not set up `iserv-proxy`. GHC already provides the interpreter and `iserv-proxy` depends on `network`, which does not build against wasi-libc.
- Add `nodejs` to `nativeBuildInputs` so GHC can evaluate Template Haskell splices.
- Disable library profiling by default because Cabal's normal profiling mode omits the profiled dynamic objects required by wasm Template Haskell.

Together these let `generic-builder` use GHC's wasm interpreter. Cross-package Template Haskell also needs wasm shared-library support, which is outside this PR.

The three failure modes were verified with the upstream bindist. The nixpkgs source-built cross compiler was not tested.

### How to test and verify the changes

Create the `nixpkgs-review` checkout:
```sh
nixpkgs-review pr 553410
```
From the resulting review shell, run:
```sh
repro_flake="github:ilkecan/ghc-wasm-nix/b564684b802c4e8fb02982658fcf34db9f2c7fc9"
review_nixpkgs="git+file://$PWD/nixpkgs"
# before
nix build "$repro_flake#interpreter-check" --override-input nixpkgs "$review_nixpkgs?rev=483daeee8c253622f6db7684620f83ceac268e89" --no-link -L
# after
nix build "$repro_flake#interpreter-check" --override-input nixpkgs "$review_nixpkgs" --no-link -L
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
GitHub: https://github.com/NixOS/nixpkgs/pull/553410
base-commit: 0914559af46af6b24aa4e778ac385a8f131c6763
