From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.tests.cuda-library-samples: build on aarch64-linux
Date: Sun, 18 Oct 2026 08:32:49 +0000
Message-ID: <575529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575529
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
```bash
# jetson on mainline
$ nix-instantiate -A tests.cuda.cudaPackages.cuda-library-samples.cublas --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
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

       error: Refusing to evaluate package 'cuda-library-samples-cublas-e57b9c4-13.4' in /home/reap/Desktop/nixpkgs/pkgs/development/cuda-modules/packages/tests/cuda-library-samples.nix:39 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-linux"
         package.meta.platforms = [
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]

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
$ nix-instantiate -A tests.cuda.cudaPackages.cuda-library-samples.cublas --arg config '{ allowUnfree = true; cudaSupport = true; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/1d89ni3z8z2dwfls56ljfwxvixqx4cgq-cuda-library-samples-cublas-e57b9c4-13.4.drv
```
  - [x] aarch64-linux (via QEMU)
```bash
$ $ nix-instantiate -A tests.cuda.cudaPackages.cuda-library-samples.cublas --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/abgm4clj94abxaslg2p2p7yz30vh8mmg-cuda-library-samples-cublas-e57b9c4-13.4.drv
```
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ nix-instantiate -A tests.cuda --arg config '{ allowUnfree = true; cudaSupport = true; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/xswav72bp1by1hp83d8hmni7zld5ds47-cuda13.4-saxpy-0-unstable-2023-07-11.drv
/nix/store/4iw5305khxg5ij18ldpbn4z1wvxxd9n6-cuda12.9-saxpy-0-unstable-2023-07-11.drv
/nix/store/kvf8pr5y5xyqradgp8mq5aqnir5dl3q1-cuda12.6-saxpy-0-unstable-2023-07-11.drv
/nix/store/frn80mxf0wxpf4c0rv29sk8v5rcif272-cuda12.8-saxpy-0-unstable-2023-07-11.drv
/nix/store/iw6a0kr6fcm52704q2pvhapf5g1s3idz-cuda13.0-saxpy-0-unstable-2023-07-11.drv
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 575529 --systems aarch64-linux --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }' --no-shell --print-result

================================================================================
PR #575529: cudaPackages.tests.cuda-library-samples: build on aarch64-linux
================================================================================
Author: 81reap
Branch: 81reap:tests-cuda-skip-unsupported -> NixOS:master
State: open

[...]

--------- Report for 'aarch64-linux' ---------
Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-575529-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575529 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'`
Commit: `2dfe4924dcd06ee6a78a2c80662c5ee95a58120f`

---
### `aarch64-linux`


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-575529-1/nixpkgs
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575529
base-commit: 49fc17e4c14586c2c262038efedb09276a624bb2
