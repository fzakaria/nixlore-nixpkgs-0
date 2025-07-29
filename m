From: "platoali" <platoali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darktable: depends on insecure libsoup_2_4
Date: Tue, 29 Jul 2025 05:17:56 +0000
Message-ID: <429268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429268
X-GitHub-Login: platoali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I try to include darktable to  my packages. It pulls libsoup-2.74.3 which is flagged as an insecure package.

```
nh os switch  --update   ~/.nixOsConfig
> Updating all flake inputs
warning: Git tree '/home/platoali/.nixOsConfig' is dirty
> Building NixOS configuration
warning: Git tree '/home/platoali/.nixOsConfig' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-manager-platoali.serviceConfig':

       … while evaluating definitions from `/nix/store/ig6wqmkcv4hvj4jczqssrkxbiv1vv0fv-source/nixos':

       … while evaluating the option `home-manager.users.platoali.home.activation.installPackages.data':

       … while evaluating definitions from `/nix/store/ig6wqmkcv4hvj4jczqssrkxbiv1vv0fv-source/modules/home-environment.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘libsoup-2.74.3’ in /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.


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
┏━ 1 Errors:
 ⋮
┃        with few security backports since and no stable release.
┃
┃        Vulnerabilities likely include (incomplete list):
┃        - CVE-2025-4948: https://gitlab.gnome.org/GNOME/libsoup/-/issues/449
┃        - CVE-2025-46421: https://gitlab.gnome.org/GNOME/libsoup/-/issues/439
┃        - CVE-2025-32914: https://gitlab.gnome.org/GNOME/libsoup/-/issues/436
┃        - CVE-2025-32913: https://gitlab.gnome.org/GNOME/libsoup/-/issues/435
┃        - CVE-2025-32912: https://gitlab.gnome.org/GNOME/libsoup/-/issues/434
┃        - CVE-2025-32911: https://gitlab.gnome.org/GNOME/libsoup/-/issues/433
┃        - CVE-2025-32910: https://gitlab.gnome.org/GNOME/libsoup/-/issues/432
┃        - CVE-2025-32909: https://gitlab.gnome.org/GNOME/libsoup/-/issues/431
┃        - CVE-2025-32907: https://gitlab.gnome.org/GNOME/libsoup/-/issues/428
┃        - CVE-2025-32053: https://gitlab.gnome.org/GNOME/libsoup/-/issues/426
┃        - CVE-2025-32052: https://gitlab.gnome.org/GNOME/libsoup/-/issues/425
┃        - CVE-2025-32050: https://gitlab.gnome.org/GNOME/libsoup/-/issues/424
┃        - CVE-2024-52531: https://gitlab.gnome.org/GNOME/libsoup/-/issues/423
┃        - CVE-2025-2784: https://gitlab.gnome.org/GNOME/libsoup/-/issues/422
┃
┃        These vulnerabilities were fixed in libsoup 3,
┃        with the vulnerable code present in libsoup 2 versions.
┃
┃
┃        You can install it anyway by allowing this package, using the
┃        following methods:
┃
┃        a) To temporarily allow all insecure packages, you can use an environment
┃           variable for a single invocation of the nix tools:
┃
┃             $ export NIXPKGS_ALLOW_INSECURE=1
┃
┃           Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
┃                 then pass `--impure` in order to allow use of environment variables.
┃
┃        b) for `nixos-rebuild` you can add ‘libsoup-2.74.3’ to
┃           `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
┃           like so:
┃
┃             {
┃               nixpkgs.config.permittedInsecurePackages = [
┃                 "libsoup-2.74.3"
┃               ];
┃             }
┃
┃        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
┃           ‘libsoup-2.74.3’ to `permittedInsecurePackages` in
┃           ~/.config/nixpkgs/config.nix, like so:
┃
┃             {
┃               permittedInsecurePackages = [
┃                 "libsoup-2.74.3"
┃               ];
┃             }
```


### Steps to reproduce

1. include  darktable to the list of packages in configuration.
2. issue the following command 
`nh os switch  --update   ~/.nixOsConfig
`

### Expected behaviour

Can  not  update the system until allowing the  unsecure package libsoup-2.47.3 .

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250725.7fd36ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source`

### Notify maintainers

@flosse @mrVanDalo @paperdigits @freyacodes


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
GitHub: https://github.com/NixOS/nixpkgs/issues/429268
