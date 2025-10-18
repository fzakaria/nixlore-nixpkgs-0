From: "cfgrw" <cfgrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option: fails to display `systemd.services` when sub-options have no defined value
Date: Sat, 18 Oct 2025 08:57:54 +0000
Message-ID: <453165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453165
X-GitHub-Login: cfgrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
- Unstable (25.11)

### Describe the bug
nixos-option fails when inspecting `systemd.services` because it attempts to access options that have no defined value, such as `systemd.services.accounts-daemon.startLimitBurst` and `systemd.services.ModemManager.startLimitBurst`.

### Steps to reproduce
```
> nixos-option systemd.services
```

### Relevant log output
1. With `networking.networkmanager.enable = true;` in /etc/nixos/configuration.nix
```
error:
       … while calling the 'concatStringsSep' builtin
         at /nix/store/gj6hz9mj23v01yvq1nn5f655jrcky1qq-nixos-option.nix:126:5:
          125|     in
          126|     lib.concatStringsSep "\n\n" (
             |     ^
          127|       lib.concatLists [

       … while calling the 'concatStringsSep' builtin
         at /nix/store/gj6hz9mj23v01yvq1nn5f655jrcky1qq-nixos-option.nix:111:17:
          110|
          111|   indent = str: lib.concatStringsSep "\n" (map (x: "  " + x) (lib.splitString "\n" str));
             |                 ^
          112|

       … while evaluating an attribute `ModemManager`

       … while evaluating an attribute `startLimitBurst`

       … while evaluating the option `systemd.services.ModemManager.startLimitBurst':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `systemd.services.ModemManager.startLimitBurst' was accessed but has no value defined. Try setting the option.
```
2. With `networking.networkmanager.enable = false;` in /etc/nixos/configuration.nix
```
error:
       … while calling the 'concatStringsSep' builtin
         at /nix/store/gj6hz9mj23v01yvq1nn5f655jrcky1qq-nixos-option.nix:126:5:
          125|     in
          126|     lib.concatStringsSep "\n\n" (
             |     ^
          127|       lib.concatLists [

       … while calling the 'concatStringsSep' builtin
         at /nix/store/gj6hz9mj23v01yvq1nn5f655jrcky1qq-nixos-option.nix:111:17:
          110|
          111|   indent = str: lib.concatStringsSep "\n" (map (x: "  " + x) (lib.splitString "\n" str));
             |                 ^
          112|

       … while evaluating an attribute `accounts-daemon`

       … while evaluating an attribute `startLimitBurst`

       … while evaluating the option `systemd.services.accounts-daemon.startLimitBurst':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `systemd.services.accounts-daemon.startLimitBurst' was accessed but has no value defined. Try setting the option.
```

### System metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.11-lqx1, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32pre20250919_07b96c1d`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers

@FireyFly @azuwis @Aleksanaa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs
- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453165
