From: "L-Colombo" <L-Colombo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zotero
Date: Sun, 29 Nov 2026 14:34:39 +0000
Message-ID: <595059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595059
X-GitHub-Login: L-Colombo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

- I have zotero listend in my systemPackages in configuration.nix
- I run sudo nixos-rebuild swtich --upgrade
- Build fails

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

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

       … while evaluating derivation 'nixos-system-nixos-26.05.15358.2ced669bc364'
         whose name attribute is located at /nix/store/cdx30r6hjyrpr1bd4kcj3ifymb49nydx-nixos-26.05/nixos/pkgs/stdenv/generic/make-derivation.nix:647:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nixos-26.05.15358.2ced669bc364'
         at /nix/store/cdx30r6hjyrpr1bd4kcj3ifymb49nydx-nixos-26.05/nixos/nixos/modules/system/activation/top-level.nix:63:7:
           62|       allowSubstitutes = false;
           63|       buildCommand = systemBuilder;
             |       ^
           64|

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'firefox-esr-140-bin-unwrapped-140.17.0esr' in /nix/store/1b73wwffhwbjdjmpg3506a0wd7y8nim3-nixos-unstable/nixos-unstable/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix:121 because it is marked as insecure

       Known issues:
        - Firefox ESR 140 reached end-of-life on 2026-10-13 and receives no further security fixes

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘firefox-esr-140-bin-unwrapped-140.17.0esr’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "firefox-esr-140-bin-unwrapped-140.17.0esr"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘firefox-esr-140-bin-unwrapped-140.17.0esr’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "firefox-esr-140-bin-unwrapped-140.17.0esr"
              ];
            }
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
make: *** [Makefile:13: upgrade] Error 1
```
### Additional context

It would appear that the issue is that package firefox-esr-140-bin, listed as dependency, has reached end of life, causing build to fail.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.3.6, NixOS, 26.05 (Yarara), 26.05.15197.5b31ff946309`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/cdx30r6hjyrpr1bd4kcj3ifymb49nydx-nixos-26.05/nixos`

### Notify maintainers

@Mynacol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/595059
