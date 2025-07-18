From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hash mismatch: kubo
Date: Fri, 18 Jul 2025 15:26:32 +0000
Message-ID: <426414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426414
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to dry-activate my nixos config for `gavin-laptop-nixos-1` (https://github.com/Pandapip1/nixos).

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ sudo nixos-rebuild switch --flake .#
[sudo] password for gavin: 
building the system configuration...
error: hash mismatch in fixed-output derivation '/nix/store/l3z50r034d3sqq9gf3axfwlxxd8sncs9-kubo-source.tar.gz.drv':
         specified: sha256-KrNP3JMkyTo6hghLLGWerH1Oz3HsnTI5jCfqRbp6AR8=
            got:    sha256-JbWt6d1cX3F2lmivjszcxcyE+wKYk+Sy03xhb4E3oHw=
error: Cannot build '/nix/store/27ab6ssyrg5wzmcq2w6mwb6df1id9r77-kubo-0.36.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9miavh2988003x7b08341a8bbhhqln3y-kubo-0.36.0
         /nix/store/b7my3c1zn1mkywm4in0ig29klm40x7zz-kubo-0.36.0-systemd_unit
         /nix/store/mnag03a62hjvkg6rm4hwmryxr3j1amd4-kubo-0.36.0-systemd_unit_hardened
error:
       … while calling the 'head' builtin
         at /nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.ipfs.serviceConfig':

       … while evaluating definitions from `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.ipfs.preStart':

       … while evaluating definitions from `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/nixos/modules/services/network-filesystems/kubo.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Cannot build '/nix/store/qvzpdwhsscpnpgdxc2amq346592yym2h-kubo-default-config.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7c6c7zmk9kb3jm7xmdxq8bg22ilrlmv9-kubo-default-config
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."gavin-laptop-nixos-1".config.system.build.toplevel' --no-link' returned non-zero exit status 102.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/426414
