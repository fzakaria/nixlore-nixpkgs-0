From: "themg95" <themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: flutter
Date: Mon, 31 Aug 2026 21:16:43 +0000
Message-ID: <558555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558555
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build Flutter (or anything that depends on Flutter) on aarch64-linux.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'flutter-wrapped-3.47.0-sdk-links'
         whose name attribute is located at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'flutter-wrapped-3.47.0-sdk-links'
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/build-support/trivial-builders/default.nix:586:9:
          585|         paths = mapPaths (path: "${path}${stripPrefix}") paths;
          586|         buildCommand = ''
             |         ^
          587|           mkdir -p $out

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'flutter-3.47.0-unwrapped'
         whose name attribute is located at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'installPhase' of derivation 'flutter-3.47.0-unwrapped'
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/development/compilers/flutter/flutter.nix:118:5:
          117|
          118|     installPhase = ''
             |     ^
          119|       runHook preInstall

       … from call site
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/development/compilers/flutter/flutter.nix:134:40:
          133|         --set FLUTTER_ALREADY_LOCKED true \
          134|         --set NIX_AAPT2_BINARY_PATH "${lib.getExe aapt}" \
             |                                        ^
          135|         --add-flags "--disable-dart-dev --packages='${flutterTools.pubcache}/package_config.json' \$NIX_FLUTTER_TOOLS_VM_OPTIONS $out/bin/cache/flutter_tools.snapshot"

       … while calling 'getExe'
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/lib/meta.nix:526:5:
          525|   getExe =
          526|     x:
             |     ^
          527|     getExe' x (

       … from call site
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/lib/meta.nix:527:5:
          526|     x:
          527|     getExe' x (
             |     ^
          528|       x.meta.mainProgram or (

       … while calling 'getExe''
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/lib/meta.nix:572:8:
          571|   getExe' =
          572|     x: y:
             |        ^
          573|     assert

       … in the condition of the assert statement
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/lib/customisation.nix:433:13:
          432|           outPath =
          433|             assert condition;
             |             ^
          434|             drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/stdenv/generic/check-meta.nix:669:9:
          668|         valid = "no";
          669|         handled = handle {
             |         ^
          670|           inherit attrs meta;

       … from call site
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/stdenv/generic/check-meta.nix:669:19:
          668|         valid = "no";
          669|         handled = handle {
             |                   ^
          670|           inherit attrs meta;

       … while calling 'handle'
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/stdenv/generic/check-meta.nix:606:5:
          605|   handle =
          606|     {
             |     ^
          607|       attrs,

       … while calling the 'seq' builtin
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/stdenv/generic/check-meta.nix:640:5:
          639|     # Give all warnings first, then error if any
          640|     seq (foldl' giveWarning null warnings) withError;
             |     ^
          641|

       … while calling the 'throw' builtin
         at «github:nixos/nixpkgs/34ab99075ac4f7e40cf037eef32cb1c360bb85e9»/pkgs/stdenv/generic/check-meta.nix:628:13:
          627|           else
          628|             throw msg;
             |             ^
          629|

       error: Refusing to evaluate package 'aapt-8.13.2-14304508' in /nix/store/fmasn49f010z71q951x7l7cbyld8p4fl-source/pkgs/by-name/aa/aapt/package.nix:49 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-linux"
         package.meta.platforms = [
           "aarch64-darwin"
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

### Additional context

This seems to be a regression caused by the PR #528976, more specifically, by the addition of this line:

```nix
 --set NIX_AAPT2_BINARY_PATH "${lib.getExe aapt}" \
```

I initially encountered this error while updating my system, and the `yubioath-flutter` package triggered it.

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 7.0.8, NixOS, 26.05 (Yarara), 26.05.20260515.d233902` (I encountered this error while trying to update my system, that's why it shows up as 26.05 here)
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Notify maintainers


@ericdallo @RossComputerGuy @FlafyDev @hacker1024 @mkg20001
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
GitHub: https://github.com/NixOS/nixpkgs/issues/558555
