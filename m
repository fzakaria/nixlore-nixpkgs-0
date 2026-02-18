From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/videoDrivers: displaylink regression due to knownVideoDriverPackages
Date: Wed, 18 Feb 2026 20:33:56 +0000
Message-ID: <491861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491861
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

> Unknown X11 driver ‘displaylink’ specified in `services.xserver.videoDrivers`.

### Steps to reproduce

Install displaylink as per the [wiki](https://wiki.nixos.org/wiki/Displaylink) and set:
```nix
services.xserver.videoDrivers = [ "displaylink" ];
```


### Expected behaviour

When displaylink is installed/configured it should accept displaylink as a driver

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source/lib/attrsets.nix:1713:13:
         1712|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1713|             head values
             |             ^
         1714|           else

       … while evaluating the attribute 'value'
         at /nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - Unknown X11 driver ‘displaylink’ specified in `services.xserver.videoDrivers`.
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."sorin".config.system.build.toplevel'' returned non-zero exit status 1.
```

### Additional context

commit https://github.com/NixOS/nixpkgs/tree/f1cb6ce disabled unknown drivers from being usable.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2`
- nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`

### Notify maintainers

@SuperSandro2000 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491861
