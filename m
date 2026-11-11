From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.nccl: allow Jetson Orin on CUDA 13.2 and later
Date: Wed, 11 Nov 2026 03:08:22 +0000
Message-ID: <586536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586536
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since CUDA 13.2, Orin uses the same SBSA packages as aarch64 servers, and NVIDIA staff say upstream packages now work on Orin. NCCL now refuses only Jetsons that still need the L4T packages.

https://forums.developer.nvidia.com/t/how-do-i-correctly-install-pytorch-on-jetpack-7-2/372773

Assisted-By: Claude Opus 5.5

### master
```bash
$ nix-instantiate -A cudaPackages.nccl --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
error:
       … in the condition of the assert statement
         at /home/reap/Desktop/nixpkgs/lib/customisation.nix:421:13:
          420|           drvPath =
          421|             assert condition;
             |             ^
          422|             drv.drvPath;

       … while evaluating the attribute 'handled'
         at /home/reap/Desktop/nixpkgs/pkgs/stdenv/generic/check-meta.nix:686:9:
          685|         valid = "no";
          686|         handled = handle {
             |         ^
          687|           inherit attrs meta;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'cuda13.4-nccl-2.32.6-1' in /home/reap/Desktop/nixpkgs/pkgs/development/cuda-modules/packages/nccl.nix:180 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-linux"
         package.meta.platforms = [
           "aarch64-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           "aarch64-linux"
         ]

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.

$ nix-instantiate -A cudaPackages_12.nccl --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
error:
       … in the condition of the assert statement
         at /home/reap/Desktop/nixpkgs/lib/customisation.nix:421:13:
          420|           drvPath =
          421|             assert condition;
             |             ^
          422|             drv.drvPath;

       … while evaluating the attribute 'handled'
         at /home/reap/Desktop/nixpkgs/pkgs/stdenv/generic/check-meta.nix:686:9:
          685|         valid = "no";
          686|         handled = handle {
             |         ^
          687|           inherit attrs meta;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'cuda12.9-nccl-2.32.6-1' in /home/reap/Desktop/nixpkgs/pkgs/development/cuda-modules/packages/nccl.nix:180 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-linux"
         package.meta.platforms = [
           "aarch64-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           "aarch64-linux"
         ]

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
### PR's branch
```bash
$ nix-instantiate -A cudaPackages.nccl --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/6n6s5jflfinwbcc6466f9qdji2ahv60l-cuda13.4-nccl-2.32.6-1.drv

$ nix-instantiate -A cudaPackages_12.nccl --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
error:
       … in the condition of the assert statement
         at /home/reap/Desktop/nixpkgs/lib/customisation.nix:421:13:
          420|           drvPath =
          421|             assert condition;
             |             ^
          422|             drv.drvPath;

       … while evaluating the attribute 'handled'
         at /home/reap/Desktop/nixpkgs/pkgs/stdenv/generic/check-meta.nix:686:9:
          685|         valid = "no";
          686|         handled = handle {
             |         ^
          687|           inherit attrs meta;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'cuda12.9-nccl-2.32.6-1' in /home/reap/Desktop/nixpkgs/pkgs/development/cuda-modules/packages/nccl.nix:183 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-linux"
         package.meta.platforms = [
           "aarch64-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           "aarch64-linux"
         ]

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build -A cudaPackages.nccl --argstr system x86_64-linux --arg config '{ allowUnfree = true; cudaSupport = true; }'
/nix/store/6is0g97h8m35n4qp5jivvh80cxc3wsbx-cuda13.4-nccl-2.32.6-1
```
  - [x] aarch64-linux
```bash
$ nix-build -A cudaPackages.nccl -A cudaPackages.nccl-tests -A ucc --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
/nix/store/1pg1m9fm6iyr9rd7f3p1wsfab4wzafi2-cuda13.4-nccl-2.32.6-1
/nix/store/nac2p2vmb4sdis7wazc93i8kbgm5swpc-cuda13.4-nccl-tests-2.21.1
/nix/store/rmc2fkqkcpb3lrf3n14winzrzmi7gw6k-ucc-1.9.0
```
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (Jetson borked at the moment 😢 )
```bash
$ cuobjdump --list-elf /nix/store/1pg1m9fm6iyr9rd7f3p1wsfab4wzafi2-cuda13.4-nccl-2.32.6-1/lib/libnccl.so.2.32.6 | grep -o 'sm_[0-9a-z]*' | sort | uniq -c
     20 sm_100
     58 sm_87
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 586536 --no-shell --print-result --systems aarch64-linux --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "8.7" ]; }' -p cudaPackages.nccl -p cudaPackages.nccl-tests -p ucc

================================================================================
PR #586536: cudaPackages.nccl: allow Jetson Orin on CUDA 13.2 and later
================================================================================
Author: 81reap
Branch: 81reap:nccl-jetson -> NixOS:master
State: open
Status: Draft

[...]

--------- Report for 'aarch64-linux' ---------
3 packages built:
cudaPackages.nccl cudaPackages.nccl-tests ucc

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-586536-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586536 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "8.7" ]; }' --package cudaPackages.nccl --package cudaPackages.nccl-tests --package ucc`
Commit: `23ce6c110059d570089c99e07f4513477c2a933a`

---
### `aarch64-linux`
<details>
  <summary>✅ 3 packages built:</summary>
  <ul>
    <li>cudaPackages.nccl</li>
    <li>cudaPackages.nccl-tests</li>
    <li>ucc</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-586536-1/nixpkgs
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586536
base-commit: a238bac4849a79e151329cdc51638d3bc7627c6c
