From: "tyler274" <tyler274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-desktop depends on EOL electron
Date: Mon, 01 Jun 2026 22:48:50 +0000
Message-ID: <526914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526914
X-GitHub-Login: tyler274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Version: 2026.3.1

### Steps to reproduce

Electron 39 is EOL and NixOS refuses to build the bitwarden-desktop package that depends on it. 

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/327905027

### Relevant log output

```console
at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/pkgs/by-name/bi/bitwarden-desktop/package.nix:203:20:
          202|
          203|     makeWrapper '${lib.getExe electron}' "$out/bin/bitwarden" \
             |                    ^
          204|       --run "ulimit -c 0" \

       … while calling 'getExe'
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/lib/meta.nix:527:5:
          526|   getExe =
          527|     x:
             |     ^
          528|     getExe' x (

       … from call site
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/lib/meta.nix:528:5:
          527|     x:
          528|     getExe' x (
             |     ^
          529|       x.meta.mainProgram or (

       … while calling 'getExe''
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/lib/meta.nix:573:8:
          572|   getExe' =
          573|     x: y:
             |        ^
          574|     assert assertMsg (isDerivation x)

       … in the condition of the assert statement
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/lib/customisation.nix:432:13:
          431|           outPath =
          432|             assert condition;
             |             ^
          433|             drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/pkgs/stdenv/generic/check-meta.nix:730:9:
          729|         valid = "no";
          730|         handled = handle {
             |         ^
          731|           inherit attrs meta;

       … from call site
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/pkgs/stdenv/generic/check-meta.nix:730:19:
          729|         valid = "no";
          730|         handled = handle {
             |                   ^
          731|           inherit attrs meta;

       … while calling 'handle'
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/pkgs/stdenv/generic/check-meta.nix:671:5:
          670|   handle =
          671|     {
             |     ^
          672|       attrs,

       … while calling the 'seq' builtin
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/pkgs/stdenv/generic/check-meta.nix:705:5:
          704|     # Give all warnings first, then error if any
          705|     builtins.seq (foldl' giveWarning null warnings) withError;
             |     ^
          706|

       … while calling the 'throw' builtin
         at «git+https://github.com/nixos/nixpkgs.git?ref=nixos-unstable&rev=331800de5053fcebacf6813adb5db9c9dca22a0c&shallow=1»/pkgs/stdenv/generic/check-meta.nix:693:13:
          692|           else
          693|             throw msg;
             |             ^
          694|

       error: Refusing to evaluate package 'electron-39.8.10' in /nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source/pkgs/development/tools/electron/binary/generic.nix:50 because it is marked as insecure

       Known issues:
        - Electron version 39.8.10 is EOL

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘electron-39.8.10’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "electron-39.8.10"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘electron-39.8.10’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "electron-39.8.10"
              ];
            }
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`


### Notify maintainers


@amarshall 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526914
