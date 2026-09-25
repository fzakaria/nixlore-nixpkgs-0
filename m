From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: Adjust to cudatoolkit being moved to alias
Date: Fri, 25 Sep 2026 09:58:56 +0000
Message-ID: <566794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566794
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to `nixpkgs-review` #553227 and ran into an evaluation error:
```
       error: attribute 'cudatoolkit' missing
       at /home/puna/.cache/nixpkgs-review/pr-553227-1/nixpkgs/pkgs/development/haskell-modules/configuration-nix.nix:225:32:
          224|     configureFlags = (drv.configureFlags or [ ]) ++ [
          225|       "--extra-lib-dirs=${pkgs.cudatoolkit.lib}/lib"
             |                                ^
          226|       "--extra-include-dirs=${pkgs.cudatoolkit}/include"

       note: trace involved the following derivations:
       derivation 'accelerate-bignum-0.3.0.0'
       derivation 'accelerate-llvm-ptx-1.4.0.0'
       derivation 'cuda-0.13.0.0'
```
I have aliases disabled on my machine, and `cudatoolkit` was moved into an alias. Change the `cudatoolkit` references to `cudaPackages.cudatoolkit`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566794
base-commit: 6b10b4d6fbfad0b11a21d854af099bf4b94e40e1
