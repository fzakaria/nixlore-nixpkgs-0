From: "PointDevice" <PointDevice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulauncher: dependency on webkitgtk_4 gives insecure dependency warning
Date: Sat, 02 Aug 2025 02:07:15 +0000
Message-ID: <430262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430262
X-GitHub-Login: PointDevice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

ulauncher has a dependency on webkitgtk_4, which then has a dependency on libsoup-2, causing an insecure package error on nixos-rebuild as libsoup2 is marked as insecure

### Steps to reproduce

include ulauncher as package
rebuild nixos

### Expected behaviour

nixos rebuild without error of insecure package

### Screenshots

_No response_

### Relevant log output
```console
warning: Git tree '/home/point/mysystem' is dirty
building the system configuration...
warning: Git tree '/home/point/mysystem' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."profiles/per-user/point".source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘libsoup-2.74.3’ in /nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.


       Known issues:
        - libsoup 2 is EOL, with many known unfixed CVEs.
       The last release happened 2023-10-11,
       with few security backports since and no stable release.

       Vulnerabilities likely include (incomplete list):
       - CVE-2025-4948: https://gitlab.gnome.org/GNOME/libsoup/-/issues/449
       - CVE-2025-46421: https://gitlab.gnome.org/GNOME/libsoup/-/issues/439
       - CVE-2025-32914: https://gitlab.gnome.org/GNOME/libsoup/-/issues/436
       - CVE-2025-32913: https://gitlab.gnome.org/GNOME/libsoup/-/issues/435
       - CVE-2025-32912: https://gitlab.gnome.org/GNOME/libsoup/-/issues/434
       - CVE-2025-32911: https://gitlab.gnome.org/GNOME/libsoup/-/issues/433
       - CVE-2025-32910: https://gitlab.gnome.org/GNOME/libsoup/-/issues/432
       - CVE-2025-32909: https://gitlab.gnome.org/GNOME/libsoup/-/issues/431
       - CVE-2025-32907: https://gitlab.gnome.org/GNOME/libsoup/-/issues/428
       - CVE-2025-32053: https://gitlab.gnome.org/GNOME/libsoup/-/issues/426
       - CVE-2025-32052: https://gitlab.gnome.org/GNOME/libsoup/-/issues/425
       - CVE-2025-32050: https://gitlab.gnome.org/GNOME/libsoup/-/issues/424
       - CVE-2024-52531: https://gitlab.gnome.org/GNOME/libsoup/-/issues/423
       - CVE-2025-2784: https://gitlab.gnome.org/GNOME/libsoup/-/issues/422

       These vulnerabilities were fixed in libsoup 3,
       with the vulnerable code present in libsoup 2 versions.


       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘libsoup-2.74.3’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "libsoup-2.74.3"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘libsoup-2.74.3’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "libsoup-2.74.3"
              ];
            }
```
### Additional context

show-trace output pointing to ulauncher
`       … while evaluating derivation 'ulauncher-5.15.7'
         whose name attribute is located at /nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildInputs' of derivation 'ulauncher-5.15.7'
         at /nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/pkgs/stdenv/generic/make-derivation.nix:537:13:
          536|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          537|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          538|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'webkitgtk-2.48.3+abi=4.0'
         whose name attribute is located at /nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source/pkgs/stdenv/generic/make-derivation.nix:482:13`

similar/related issue with ocra-slicer package #429433

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/a13rl87yjhzqrbkc4gb0mrwz2mfkivcf-stdenv-linux
copying path '/nix/store/a13rl87yjhzqrbkc4gb0mrwz2mfkivcf-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250725.7fd36ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source`

### Notify maintainers

@aaronjanse

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430262
