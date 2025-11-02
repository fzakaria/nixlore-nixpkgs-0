From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rebild upgrade
Date: Sun, 02 Nov 2025 07:25:29 +0000
Message-ID: <457730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457730
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

why did you remove support for kernel 6.16 and, accordingly, zfs-kernel-2.3.4 from 25.05?

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos/lib/attrsets.nix:1571:13:
         1570|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1571|             head values
             |             ^
         1572|           else
       … while evaluating the attribute 'value'
         at /nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos/lib/modules.nix:1083:7:
         1082|     // {
         1083|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1084|       inherit (res.defsFinal') highestPrio;
       … while evaluating the option `system.build.toplevel':
       … while evaluating definitions from `/nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos/nixos/modules/system/activation/top-level.nix':
       … while evaluating the option `assertions':
       … while evaluating definitions from `/nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos/nixos/modules/system/boot/systemd.nix':
       … while evaluating the option `systemd.services':
       … while evaluating definitions from `/nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos/nixos/modules/services/logging/logrotate.nix':
       … while evaluating the option `services.logrotate.enable':
       … while evaluating the option `users.groups':
       … while evaluating definitions from `/nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos/nixos/modules/config/resolvconf.nix':
       … while evaluating the option `networking.resolvconf.enable':
       … while evaluating the option `environment.etc':
       … while evaluating definitions from `/nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos/nixos/modules/hardware/video/nvidia.nix':
       … while evaluating the option `hardware.nvidia.enabled':
       … while evaluating the option `hardware.nvidia.package':
       … while evaluating definitions from `/etc/nixos/configuration.nix':
       … while evaluating the option `boot.kernelPackages':
       … while evaluating definitions from `/etc/nixos/configuration.nix':
       (stack trace truncated; use '--show-trace' to show the full, detailed trace)
       error: linux 6.16 was removed because it reached its end of life upstream
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.12, NixOS, 25.05 (Warbler), 25.05.811621.c8aa8cc00a5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/457730
