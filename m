From: "siflfran" <siflfran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Sat, 17 Oct 2026 09:10:33 +0000
Message-ID: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192
X-GitHub-Login: siflfran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Edited by @me-and to format code parts for easier reading*

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After updating nixpkgs in my flake.lock, building my NixOS system fails while
building the Linux kernel module aggregation derivation.

The relevant error is:

```console
cat: kernel/drivers/hwmon/zenpower/zenpower.ko.cer: No such file or directory
cat: misc/acpi_call.ko.cer: No such file or directory
```

The failure appears related to commit 6bd752674493
("aggregateModules: merge certificates from external modules"), which
generates module certificate paths from modules.dep and tries to concatenate
them into modules.cer. The kernel/module-signing change in c736bb8bdbad
("linux: generate deterministic module signatures and certificates") may
also be relevant.

My configuration adds these external modules:

```nix
boot = lib.mkIf config.services.tlp.enable {
  kernelModules = [ "acpi_call" ];
  extraModulePackages = with config.boot.kernelPackages; [ acpi_call ];
};

boot.extraModulePackages = [ config.boot.kernelPackages.zenpower ];
```

Both packages are taken from config.boot.kernelPackages.

The failing derivation is:
  /nix/store/q04gy37ysfvpzmzvm1dqv8dqw8s1079b-linux-7.2.11-modules.drv

### Steps to reproduce

Use nixpkgs 353adf2b445918e611dfe26e27876696d640f48f

Add
```nix
boot = {
  kernelModules = [ "acpi_call" ];
  extraModulePackages = with config.boot.kernelPackages; [ acpi_call ];
};
```

to the config. Do nixos-rebuild switch.

### Minimal reproducer

```nix

```

### Expected behaviour

Kernel module aggregation does not fail.

### Screenshots

_No response_

### Relevant log output

```console
❯ nix log /nix/store/q04gy37ysfvpzmzvm1dqv8dqw8s1079b-linux-7.2.11-modules.drv
structuredAttrs is enabled
created 363 symlinks in user environment
structuredAttrs is enabled
kernel version is 7.2.11
cat: kernel/drivers/hwmon/zenpower/zenpower.ko.cer: No such file or directory
cat: misc/acpi_call.ko.cer: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261012.6aa7ad7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - channels(…): `"home-manager, nixgl, nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wzd256m3cw2wihaxdky68c01h8qycipy-nixpkgs/nixpkgs`

### Notify maintainers

@emilazy 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575192
