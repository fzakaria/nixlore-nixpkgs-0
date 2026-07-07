From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/initrd.systemd: hangs boot of Proxmox guest VMs (randomly)
Date: Tue, 07 Jul 2026 13:48:53 +0000
Message-ID: <539277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539277
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

My oppiniated base NixOS config currently works without issue on 10 machines, some bare-metal, some QEMU VMs, and a VMware workstation VM.
I've tried to apply  it to 2 VMs that are hosted in a Proxmox OS server.

Both VMs are exactly identically configured, except for hostsname, IP addresses, various runtime services and podman containers, and also one of them has 2 NVidia GPUs while the other has none. Let's call them aigpu and aisvc for clarity. aisvc is the failing one.

With the default 26.05 config, both VMs boot flawlessly.

With my base config, aigpu always boots reliably.

aisvc with my config applied *nearly* always hangs early on the boot process (although not 100% of the time) with the following log:

https://github.com/user-attachments/assets/28352d1f-3d67-41f5-aa0e-f87bb2928767

Things I tried:

- waiting > 90s in case a systemd service needs to time-out (although this usually logs that this is the case to the display) (doesn't change anything)
- pinging the hung VM (fails)
- selectively disabling / enabling `hardware.enableAllFirmware` and `hardware.enableAllHardware` (changed nothing)
- double checking both VM's config on Proxmox (exact identical setup, except for MACs, obviously)
- adding the NVidia drivers (and enabling `hardware.graphics`) to aisvc (without giving it an actual GPU though) (changed nothing)
- running the config directly as a QEmu VM (built with `nix build .#nixosConfigurations.aisvc.config.system.build.vm`) on my dev system (it booted fine, although I only tried booting twice)
- adding ```nixboot.kernelParams = [
    "systemd.log_level=debug"
    "systemd.log_target=console"
    "udev.log_level=debug"
  ];``` to my config gave me these logs:

https://github.com/user-attachments/assets/a83bcf33-bb34-4ac5-81a0-74069918d669

after reboot:

https://github.com/user-attachments/assets/de4d7b18-2973-4e2b-b847-218730bdc835

- my config sets `boot.initrd.systemd.enable = lib.mkDefault true;` so for these VMs i overrode this setting to false. **Since then I have 100% boot success**. But I also get a warning that this method will by deprecated soon and I must switch to initrd.systemd, so it's only a short-term workaround.

I'm suspecting a race condition in `initrd.systemd`, due to the bug never appearing on the
identically configured (boot-wise) aigpu VM and not having 100% boot failure on the aisvc VM, but I don't know how to move forward from here.

## Proxmox configs of the failing VM

### hardware

https://github.com/user-attachments/assets/afb0a919-4a27-4c54-8304-43007083fe72

### options

https://github.com/user-attachments/assets/66c8471b-30de-431f-a3a5-727d92c30fd5

## Nix config (relevant parts)
```nix
      imports = [
        (modulesPath + "/profiles/qemu-guest.nix")
      ];

      services = {
        qemuGuest.enable = lib.mkDefault true;
      };

      boot = {
        initrd = {
          availableKernelModules = [
            "uhci_hcd"
            "virtio_pci"
            "virtio_scsi"
            "sd_mod"
            "sr_mod"
            "ata_piix"
          ];
          kernelModules = [ ];
          systemd.enable = true;    ##### setting this to false makes the issue go away
        };
        kernelModules = [ ];
        extraModulePackages = [ ];
        kernelPackages = pkgs.linuxPackages_latest;
        loader = {
          grub = {
            device = lib.mkDefault "/dev/sda";
            devices = [ "nodev" ];
            useOSProber = true;
          };
          efi.canTouchEfiVariables = true;
        };
        growPartition = lib.mkDefault true;
        kernelParams = [
          "consoleblank=0" # disable console blanking entirely - the screen will never go blank
        ];

        tmp.cleanOnBoot = lib.mkDefault true;
      };

      hardware = {
        enableAllHardware = true;
        enableAllFirmware = true;
        graphics.enable = true;
      };
```
### Steps to reproduce

See above config. I only had the problem when running specifically on proxmox

### Expected behaviour

The boot process should not hang :)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260705.615d21f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/isf51advczr4c05k0l8pgdc25wn1y5ma-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539277
