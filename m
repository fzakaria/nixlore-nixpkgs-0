From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torch-bin: derive cuda-bindings from cudaPackages
Date: Fri, 18 Sep 2026 18:49:00 +0000
Message-ID: <564686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564686
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`torch-bin` is marked broken with the default `cudaPackages`, and the message tells the user how to fix it:
```console
$ nix eval --impure --expr '(import <nixpkgs> { config.allowUnfree = true; }).python3Packages.torch-bin.drvPath'
error: Refusing to evaluate package 'python3.14-torch-2.13.0' because it has problems:
- unsupported-cuda-version (kind "broken"): cudaPackages is too old (12.9).
  PyTorch expects cuda-bindings>=13.0.3, current is 12.9.7.
  Please override cudaPackages with a more recent version.
```
Following that advice did not work, and the failure said something self-contradictory:
```console
$ nix eval --impure --expr '... torch-bin.override { cudaPackages = pkgs.cudaPackages_13; } ...'
- unsupported-cuda-version (kind "broken"): cudaPackages is too old (13.2).
  PyTorch expects cuda-bindings>=13.0.3, current is 12.9.7.
```
`cuda-bindings` is a separate argument, supplied by the python package set:
```nix
# pkgs/top-level/python-packages.nix
cuda-bindings = callPackage ../development/python-modules/cuda-bindings { };
```
so it is bound to the default `cudaPackages` and overriding this package's `cudaPackages` leaves it behind. `cuda-bindings` does follow `cudaPackages` when it is asked to:
```console
$ nix eval --impure --expr '
let pkgs = import <nixpkgs> { config.allowUnfree = true; }; in {
  default    = pkgs.python3Packages.cuda-bindings.version;
  withCuda13 = (pkgs.python3Packages.cuda-bindings.override { cudaPackages = pkgs.cudaPackages_13; }).version;
}'
{ default = "12.9.7"; withCuda13 = "13.2.0"; }
```
Deriving it from the `cudaPackages` actually passed in makes the advice work:
```console
$ nix eval --impure --expr '... patched.override { cudaPackages = pkgs.cudaPackages_13; } ...'
"python3.14-torch-2.13.0.drv"
```
The default is unchanged: with the default `cudaPackages` the override resolves to the same `cuda-bindings`, and the derivation is bit-identical before and after.
```console
$ nix eval --impure --expr 'stock.drvPath == patched.drvPath'   # called as python-packages.nix does
true
```
The message also reported a version it was not checking: the condition tested `cuda-bindings.version` while the text interpolated `cudaPackages.cudaMajorMinorVersion`, which is where the "too old (13.2)" above came from. It now names both and says which is which.

I searched open and closed issues and pull requests for "torch-bin cuda-bindings" and "torch-bin unsupported-cuda-version" and found nothing.

Verified by evaluation rather than a completed build: with `cudaPackages_13` the override is what makes the derivation evaluate at all, and a partial build confirmed it pulls `python3.14-cuda-bindings-13.2.0` where the unpatched package pulls 12.9.7. I stopped the build before it finished because `cudaPackages_13` is not in the binary cache and building it exhausted the disk on this machine; the default path is unaffected and its drvPath is unchanged, as shown above.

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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

*This summary was drafted with Claude Code (claude-opus-5) assisting, disclosed here separately from the commit trailer per the automation/AI policy. The evaluations and the build quoted above were run on my own machine and I have reviewed both the change and this summary.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564686
base-commit: 735eb1535c9d816dffa90a2cd357050ff7e025f3
