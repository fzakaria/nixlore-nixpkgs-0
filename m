From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python314.asyncstdlib: not supported for interpreter python3.14
Date: Fri, 20 Mar 2026 12:14:14 +0000
Message-ID: <501616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501616
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

(on master 26.05.20260318.b40629e)

Building home assistant with `services.home-assistant.extraComponents = [ "denonavr" ]` fails to evaluate because denonavr depends on asyncstdlib which does not officially support python314. It does seem to work anyway, as far as denonavr is concerned? The denonavr git repo claims to be updated to 3.14 already.

### Steps to reproduce

Add `services.home-assistant.extraComponents = [ "denonavr" ]` to a configuration.

### Expected behaviour

successfully evaluates, even though it's technically unsupported

### Screenshots

_No response_

### Relevant log output
```console
❯ nh os switch --ask
> Building NixOS configuration
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-jupiter-26.05.20260320.41f80e2'
         whose name attribute is located at /nix/store/fza60x663r1jkxvw3773g1dnircc4agp-source/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-jupiter-26.05.20260320.41f80e2'
         at /nix/store/fza60x663r1jkxvw3773g1dnircc4agp-source/nixos/modules/system/activation/top-level.nix:64:7:
           63|       passAsFile = [ "extraDependencies" ];
           64|       buildCommand = systemBuilder;
             |       ^
           65|

       … while evaluating the option `environment.etc."systemd/system".source':

       … while evaluating the option `systemd.units."home-assistant.service".text':

       … while evaluating definitions from `/nix/store/fza60x663r1jkxvw3773g1dnircc4agp-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-assistant.environment':

       … while evaluating definitions from `/nix/store/fza60x663r1jkxvw3773g1dnircc4agp-source/nixos/modules/services/home-automation/home-assistant.nix':

       … while calculating requiredPythonModules for python3.14-denonavr-1.3.2:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: asyncstdlib-3.13.3 not supported for interpreter python3.14
```
### Additional context

Hi, as a side note; I am wondering what the best practice is for reporting bugs like this? Should I be reporting these against home-assistant? I welcome any feedback on how to better write these since it seems I have now wrote in two.

I am also interested in what the usual method for fixing this would be? I'd be happy to PR something, but I am unsure if we would override the disable for home-assistant? or do we just leave it broken?

I'd love to know what the best practice is (especially if I can do this better, like directly contributing a fix or if I am doing a bad job!)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/iyzvfr3ifmgaliazg1vc5jdsp0m760rk-source`

### Notify maintainers

(home assistant, denonavr has no maintainers, hope thats okay!) @fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501616
