From: "CJc0de" <CJc0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: omnissa-horizon-client
Date: Tue, 19 Aug 2025 19:30:24 +0000
Message-ID: <435078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435078
X-GitHub-Login: CJc0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. run `export NIXPKGS_ALLOW_UNFREE=1`
2. then `nix-shell -p omnissa-horizon-client`

and you get:
```
       error: Package ‘libxml2-2.13.8’ in /nix/store/kx37nlgm4lx1m8xdvjvnidh5x8j0plk9-nixos/nixos/pkgs/development/libraries/libxml2/default.nix:159 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2025-49794
        - CVE-2025-49796
        - CVE-2025-6021
```
### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

couldn't search hydra, see Additional context

### Relevant log output
```console
[cjcode@CJcode0x01:~]$ export NIXPKGS_ALLOW_UNFREE=1

[cjcode@CJcode0x01:~]$ nix-shell -p omnissa-horizon-client
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/kx37nlgm4lx1m8xdvjvnidh5x8j0plk9-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/kx37nlgm4lx1m8xdvjvnidh5x8j0plk9-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:534:13:
          533|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          534|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          535|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘libxml2-2.13.8’ in /nix/store/kx37nlgm4lx1m8xdvjvnidh5x8j0plk9-nixos/nixos/pkgs/development/libraries/libxml2/default.nix:159 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2025-49794
        - CVE-2025-49796
        - CVE-2025-6021

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘libxml2-2.13.8’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "libxml2-2.13.8"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘libxml2-2.13.8’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "libxml2-2.13.8"
              ];
            }
```
### Additional context

While this issue isn't really a bug, I was unsure what to mark this as and so chose build failure as the classification.
Please change the classification if needed.

The issue is that one of the dependencies `libxml2-2.13.8` is marked as insecure so it was (rightfully) refused to evaluate.

I am fairly sure that the solution may be to update the package to 2506 https://docs.omnissa.com/bundle/horizon-client-linux-rnV2506/ along with using a newer version of the dependency

also I couldn't see whether hydra could reproduce this build failure as when I searched for the package https://hydra.nixos.org/search?query=omnissa-horizon-client
I got this failure on
- LibreWolf and Brave on desktop
  - 152.78.0.24 (Southampton Uni, JANET ISP)
  - ipv6 is a residential IP address that won't be on any block lists
- Firefox on mobile:
  - 185.253.98.86, 2001:ac8:31:365::27 (Proton VPN)

500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%firexo%', 2='10'] at /nix/store/szjcsgy0f24mi7jn2mr53b6psxvj43vv-hydra-0.1.20250814.fd0b8ec/libexec/hydra/lib/Hydra/Controller/Root.pm line 538

https://github.com/user-attachments/assets/e2228804-dd61-4385-b49a-a45a14bcca6e

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11pre841808.85dbfc7aaf52`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/kx37nlgm4lx1m8xdvjvnidh5x8j0plk9-nixos/nixos`

### Notify maintainers

@mhutter

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435078
