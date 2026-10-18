From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.nvmath-python: use the default cudaPackages
Date: Sun, 18 Oct 2026 07:50:55 +0000
Message-ID: <575518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575518
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvmath-python` pinned `cudaPackages_13_1` because it needs CUDA >= 13.1, but < 14. CUDA 13.0 and 13.1 cannot target Jetson Orin, so `cudaCapabilities = [ "8.7" ]` throws and aborts the nixpkgs CI evaluation.

Now it uses the default package set and marks the package broken outside the support range, just like `cupti-python`.

https://github.com/81reap/nixpkgs/blob/2f410ead01721d714c242321c8abc4521c0e1331/pkgs/development/python-modules/cupti-python/default.nix#L164-L165

Assisted-By: Claude Opus 5.5
```bash
# on mainline
$ nix-instantiate -A python3Packages.nvmath-python --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
error:
       … while evaluating a branch condition
         at /home/reap/Desktop/nixpkgs/pkgs/development/interpreters/python/passthrufun.nix:43:13:
           42|             name: value:
           43|             if lib.isDerivation value then
             |             ^
           44|               lib.extendDerivation (

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/reap/Desktop/nixpkgs/lib/customisation.nix:323:7:
          322|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
          323|       makeOverridable f allArgs
             |       ^
          324|     else

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cudaPackages_13_1.backendStdenv has failed assertions:
       - Requested Jetson Orin (8.7) CUDA capabilities (["8.7"]) are not supported by CUDA 13.1; use CUDA 12 or CUDA 13.2 and later
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-instantiate -A python3Packages.nvmath-python --arg config '{ allowUnfree = true; cudaSupport = true; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/xw84bkcarsnb5w979yhks021200wpg6r-python3.14-nvmath-python-1.0.0.dr
```
  - [x] aarch64-linux (via QEMU)
```bash
$ nix-instantiate -A python3Packages.nvmath-python --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/klxa5f0lrag2j8z9gxd399ib41z7mvvs-python3.14-nvmath-python-1.0.0.drv
```
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ nix-instantiate --eval -A python3Packages.nvmath-python.meta.broken --arg config '{ allowUnfree = true; cudaSupport = true; }'
false

$  nix-instantiate --eval -A python3Packages.nvmath-python.meta.broken --arg config '{ allowUnfree = true; cudaSupport = true; }' --arg overlays '[ (final: prev: { cudaPackages = final.cudaPackages_12_9; }) ]'
true
```
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575518
base-commit: 7939f5434d6ddcd322c139385fa39e40d881137f
