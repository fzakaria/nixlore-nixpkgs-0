From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/facter: type mismatch when parsing driver_modules
Date: Sun, 07 Dec 2025 15:53:09 +0000
Message-ID: <468710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468710
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Just created `facter.json` today with the standalone `nixos-facter` when following `nixos-anywhere`'s quick start guide, and happen to find out there is a in-tree one by accident. So I just change the option to use the in-tree module, and get the `expected a string but found a list: [ "bochs" ]` error.


### Steps to reproduce

1. Following `nixos-anywhere`'s quick start guide (which asks you to use standalone nixos-facter flake) to deploy to Oracle Cloud free x86 instance. Need to use 24.11 kexec from `nix-community/nixos-images` as the 25.05 causes OOM.
2. Use the generated `facter.json` with in-tree module instead.

I did not complete step 1 fully, as I made mistakes in the configuration that won't evaluate, so it only did kexec and generate `facter.json` for me. I only discovered this issue after I switched to in-tree module and did a local build test.

### Expected behaviour

Can build the system.

### Screenshots

_No response_

### Relevant log output

```console
… from call site
         at /nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source/nixos/modules/hardware/facter/graphics/default.nix:20:9:
           19|       default = lib.remove "nouveau" (
           20|         lib.uniqueStrings (
             |         ^
           21|           facterLib.collectDrivers (config.hardware.facter.report.hardware.graphics_card or [ ])

       … while calling 'uniqueStrings'
         at /nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source/lib/lists.nix:1894:19:
         1893|   */
         1894|   uniqueStrings = list: attrNames (groupBy id list);
             |                   ^
         1895|

       … while calling the 'attrNames' builtin
         at /nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source/lib/lists.nix:1894:25:
         1893|   */
         1894|   uniqueStrings = list: attrNames (groupBy id list);
             |                         ^
         1895|

       … while calling the 'groupBy' builtin
         at /nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source/lib/lists.nix:1894:36:
         1893|   */
         1894|   uniqueStrings = list: attrNames (groupBy id list);
             |                                    ^
         1895|

       … while evaluating the return value of the grouping function passed to builtins.groupBy

       error: expected a string but found a list: [ "bochs" ]
```

Looks like somewhere in the code it assumes `driver_modules` to be a string, but the generated json has it as an array:

```
    "graphics_card": [
      {
        "index": 13,
        "attached_to": 0,
        "class_list": [
          "graphics_card",
          "pci"
        ],
        "bus_type": {
          "hex": "0004",
          "name": "PCI",
          "value": 4
        },
        "slot": {
          "bus": 0,
          "number": 2
        },
        "base_class": {
          "hex": "0003",
          "name": "Display controller",
          "value": 3
        },
        "sub_class": {
          "hex": "0000",
          "name": "VGA compatible controller",
          "value": 0
        },
        "pci_interface": {
          "hex": "0000",
          "name": "VGA",
          "value": 0
        },
        "vendor": {
          "hex": "1234",
          "value": 4660
        },
        "sub_vendor": {
          "hex": "1af4",
          "value": 6900
        },
        "device": {
          "hex": "1111",
          "value": 4369
        },
        "sub_device": {
          "hex": "1100",
          "value": 4352
        },
        "revision": {
          "hex": "0002",
          "value": 2
        },
        "model": "VGA compatible controller",
        "sysfs_id": "/devices/pci0000:00/0000:00:02.0",
        "sysfs_bus_id": "0000:00:02.0",
        "resources": [
          {
            "type": "mem",
            "base": 2147483648,
            "range": 16777216,
            "enabled": true,
            "access": "read_only",
            "prefetch": "no"
          },
          {
            "type": "mem",
            "base": 2164334592,
            "range": 4096,
            "enabled": true,
            "access": "read_write",
            "prefetch": "no"
          },
          {
            "type": "mem",
            "base": 786432,
            "range": 131072,
            "enabled": false,
            "access": "read_write",
            "prefetch": "no"
          }
        ],
        "detail": {
          "function": 0,
          "command": 3,
          "header_type": 0,
          "secondary_bus": 0,
          "irq": 0,
          "prog_if": 0
        },
        "driver": "bochs-drm",
        "driver_module": "bochs",
        "drivers": [
          "bochs-drm"
        ],
        "driver_modules": [
          "bochs"
        ],
        "module_alias": "pci:v00001234d00001111sv00001AF4sd00001100bc03sc00i00"
      }
    ],
```

### Additional context

_No response_

### System metadata

This is from the current building machine, as the target machine haven't finished deployment:
```
fetching path input 'path:/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, i686-windows, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/excalibur/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/excalibur/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/excalibur/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/excalibur/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`
```

### Notify maintainers

@Mic92 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468710
