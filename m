From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox: VBoxManage list subcommands "hostonlyifs" and "bridgeifs" do not work
Date: Sun, 16 Nov 2025 18:02:40 +0000
Message-ID: <462312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462312
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

VBoxManage commands `list bridgedifs` and `list hostonlyifs` result in an error
This bug is present on both 25.05 and 25.11 versions of the `virtualbox` package
This causes a downstream issue in the `vagrant` package
```
❯ VBoxManage list bridgedifs
VBoxManage: error: Method getNetworkInterfaces is not implemented
VBoxManage: error: Details: code NS_ERROR_NOT_IMPLEMENTED (0x80004001), component HostWrap, interface IHost, callee nsISupports
VBoxManage: error: Context: "COMGETTER(NetworkInterfaces)(ComSafeArrayAsOutParam(hostNetworkInterfaces))" at line 152 of file VBoxManageList.cpp

❯ VBoxManage list hostonlyifs
Oracle VirtualBox Command Line Management Interface Version 7.2.4
Copyright (C) 2005-2025 Oracle and/or its affiliates

VBoxManage: error: Unknown subcommand "hostonlyifs".

Usage - View system information and VM configuration details:

  VBoxManage list [--long] [--platform-arch= x86 | arm] [--sorted] [bridgedifs | cloudnets | cloudprofiles | cloudproviders | cpu-profiles | dhcpservers | dvds | extpacks | floppies | groups | hddbackends
      | hdds | hostcpuids | hostdrives | hostdvds | hostfloppies | hostinfo | hostonlyifs | hostonlynets | intnets | natnets | ostypes | ossubtypes | runningvms | screenshotformats | systemproperties |
      usbfilters | usbhost | vms | webcams]
```

### Steps to reproduce

Open your terminal or terminal emulator, enter `VBoxManage list hostonlyifs` and `VBoxManage list bridgedifs`
Both should give an error

### Expected behaviour

Both of the aforementioned commands should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My `virtualization.nix` where i keep all the virtualization related things, import into your nix config for a similar setup
```
{ config, pkgs, inputs, ... }:

{

        # This overlay allows to pull from unstable repo with pkgs.unstable
        nixpkgs.overlays = [
                (final: prev: {
                        unstable = import inputs.nixpkgs-unstable {
                                system = "x86_64-linux";
                                config.allowUnfree = true;
                        };
                })
        ];

        virtualisation = {
                virtualbox = {
                        host = {
                                enable = true;
                                enableKvm = true;
                                enableExtensionPack = false;
                                addNetworkInterface = false;
                                package = pkgs.unstable.virtualbox;
                        };
                };

                libvirtd = {
                        enable = true;
                        qemu = {
                                package = pkgs.qemu_kvm;
                                swtpm.enable = true;
                                ovmf.enable = true;
                        };
                };

                docker = {
                        enable = true;
                        enableOnBoot = false;
                };
        };
}
```

### System metadata

fetching path input 'path:/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/vq4rhcvzirkrdqpjbvza22ifnp6q444w-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/m6k74jfgvy3k8w4z8qdhpxw003534245-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/c88yrfvfd7a4z9irkch1c2y0smc65pr3-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/nix/store/vq4rhcvzirkrdqpjbvza22ifnp6q444w-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/m6k74jfgvy3k8w4z8qdhpxw003534245-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/c88yrfvfd7a4z9irkch1c2y0smc65pr3-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ayb0kxl9hkzrpb8pr9rqh8z6365l7x5i-lix-2.91.3/share`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`


### Notify maintainers

@svanderburg 
@FriedrichAltheide 
@blitz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462312
