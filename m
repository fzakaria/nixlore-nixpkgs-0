From: "tuxerator" <tuxerator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/image/repart.nix: mounting partitions on boot times out
Date: Wed, 12 Nov 2025 15:38:04 +0000
Message-ID: <460963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460963
X-GitHub-Login: tuxerator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The boot process fails due to the mount for `/dev/disk/by-label/nixos` timing out.

### Steps to reproduce

- Build `image.nix` with `nix-build '<nixpkgs/nixos>' -A config.system.build.image -I nixos-config=image.nix`
```nix
# file: image.nix
{
  modulesPath,
  pkgs,
  config,
  lib,
  ...
}:

{
  imports = [
    (modulesPath + "/image/repart.nix")
  ];
  # Network config
  networking.useNetworkd = true;
  systemd.network.wait-online.enable = false;
  networking.firewall.enable = false;

  # Boot
  boot.initrd.systemd.enable = true;
  boot.loader.grub.enable = false;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.kernelParams = [

    # For systemd debugging:
    #
    "systemd.log_level=debug"
    "systemd.journald.forward_to_console=1"
  ];

  # TODO Populate these automatically from the repart config.
  boot.initrd.availableKernelModules = [
    "squashfs"
    "ext4"
    "overlay"
  ];

  fileSystems."/".device = "/dev/disk/by-label/nixos";

  image.repart =
    let
      inherit (pkgs.stdenv.hostPlatform) efiArch;
    in
    {
      name = "image";

      partitions = {
        esp = {
          contents = {
            "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
              "${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";

            "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
              "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
          };
          repartConfig = {
            Format = "vfat";
            Label = "boot";
            SizeMinBytes = "200M";
            Type = "esp";
          };
        };

        "root" = {
          storePaths = [ config.system.build.toplevel ];
          repartConfig = {
            Type = "root";
            Format = "ext4";
            Label = "nixos";
            Minimize = "guess";
          };
        };
      };
    };
}
```
- Flash to usb drive with `sudo dd if=result/image.raw of=/dev/sdX bs=4M status=progress`
- Boot from the usb drive

### Expected behaviour

Successfull boot

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Boots successful in a VM

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.11 (Xantusia), 25.11.20251006.8913c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pjb949sp1v88kps52d0bkvq00phmdzsz-source`

### Notify maintainers

@nikstur  @WilliButz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460963
