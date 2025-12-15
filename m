From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsoup-2.74.3: Can't get rid of it after upgrading to 25.11
Date: Mon, 15 Dec 2025 12:18:43 +0000
Message-ID: <471013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471013
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

It seems impossible to rebuild my system unless I list this pkg under `permittedInsecurePackages`. If I don't do that I get this error:
```
error: Package ‘libsoup-2.74.3’ in /nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.
```

The only references to that pkg in the `nix store` for me are:
```
ls /nix/store/*-libsoup-2*
Permissions Size User Date Modified Name
.r--r--r--  3,1k root  1 ene  1970   /nix/store/9w45lq8zrivb1j78qfxvgxkgs7hfni29-libsoup-2.74.3.tar.xz.drv
.r--r--r--  1,5M root  1 ene  1970   /nix/store/70zqycxbsmdp55wnbl045p5jc178pc27-libsoup-2.74.3.tar.xz
.r--r--r--  5,0k root  1 ene  1970   /nix/store/ispva2zhziq0xdl6qignsiayas5dhhsk-libsoup-2.74.3.drv
```

I've cleaned profiles, garbage collect the store...but without luck.

### Steps to reproduce

Simply trying to rebuild the system produces the error unless "libsoup-2.74.3" is listed under permittedInsecurePackages.

### Expected behaviour

Rebuild my system without error.

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘libsoup-2.74.3’ in /nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.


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
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."acb-nixos".config.system.build.toplevel' --dry-run --impure' returned non-zero exit status 1.
```

### Additional context

I use flakes to manage my system.
It seems I can't find which pkg depends on this version of libsoup in order to remove it from my config and try again.
How can I solve this error?
Thanks for your help.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 25.11 (Xantusia), 25.11.20251215.c8cfcd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos-24.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source`

### Notify maintainers

@lovek323 
@7c6f434c 
@bobby285271 
@dasj19 
@hedning 
@jtojnar 
@bobby285271 
@dasj19 
@hedning 
@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471013
