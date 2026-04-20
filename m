From: "Tschebbischeff" <Tschebbischeff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: swapon cannot find mkswap
Date: Mon, 20 Apr 2026 13:21:44 +0000
Message-ID: <450749.c4281109282@nixpkgs.nixlore.dev>
In-Reply-To: <450749@nixpkgs.nixlore.dev>
References: <450749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450749#issuecomment-4281109282
X-GitHub-Login: Tschebbischeff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why the pagesize mismatch happens in the first place.
 - I deployed NixOS on a Raspberry Pi 5 with nvmd/nixos-raspberrypi and used disko with the config at the bottom
 - The swap is configured similarly on my x86_64 workstation and on a Raspberry Pi 4 (not using nvmd/nixos-raspberrypi), where I didn't get any issues
 - So the original issue of the wrong pagesize might just be an issue with nvmd/nixos-raspberrypi, disko or just with my understanding of how to configure the swap correctly

In any case I needed to work around this issue and made it possible for the service to find mkswap as follows:

1. Find the exact `${UNIT_NAME}` for your swapfile either from the logs of the switch ("the following units failed: ${UNIT_NAME}") or with `systemctl --list-units --type=swap` (E.g. for the author above it is "swapfile.swap", for me it is "\x2eswapvol-swapfile.swap")
2. Add the following configuration to your NixOS config:
```
    systemd.units."${UNIT_NAME}" = {
      overrideStrategy = "asDropin";
      text = ''
        [Swap]
        Environment="PATH=${pkgs.util-linux}/bin"
      '';
    };
```
N.B.: If you have a backslash in there, like me, don't forget to escape it, so my config looked like this: `systemd.units."\\x2eswapvol-swapfile.swap" = {`

Adding this drop-in made the unit run successfully by finding mkswap and recreating the swapfile as needed.
Subsequent reboot yielded no recurring issue, not using impermanence though, so works as expected.

Disko config I used:
```
let
  DISK_PATH="/dev/mmcblk0";
  LUKS_DEVICE_NAME="crypted";
  LUKS_PASSWORD_FILE="/tmp/redacted";
  LUKS_KEY_MOUNTPOINT="/redacted";
  LUKS_KEY_FILENAME="redacted";
  LUKS_KEY_DEVICE_UUID="--REDACTED--";
in {
  boot.initrd.luks.devices."${LUKS_DEVICE_NAME}".keyFile = "${LUKS_KEY_MOUNTPOINT}/${LUKS_KEY_FILENAME}";
  disko.devices = {
    disk = {
      main = {
        type = "disk";
        device = "${DISK_PATH}";
        content = {
          type = "gpt";
          partitions = {
            FIRMWARE = {
              label = "FIRMWARE";
              priority = 1;
              type = "0700"; # Microsoft basic data
              attributes = [ 0 ];
              size = "1024M";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot/firmware";
                mountOptions = [
                  "noatime"
                  "noauto"
                  "x-systemd.automount"
                  "x-systemd.idle-timeout=1min"
                ];
              };
            };
            ESP = {
              label = "ESP";
              type = "EF00"; # EFI System Partition
              attributes = [ 2 ]; # Legacy BIOS Bootable, for U-Boot to find extlinux config
              size = "1024M";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = [
                  "noatime"
                  "noauto"
                  "x-systemd.automount"
                  "x-systemd.idle-timeout=1min"
                  "umask=0077"
                ];
              };
            };
            luks = {
              size = "100%";
              content = {
                type = "luks";
                name = "${LUKS_DEVICE_NAME}";
                # disable settings.keyFile if you want to use interactive password entry
                passwordFile = "${LUKS_PASSWORD_FILE}";
                settings = {
                  allowDiscards = true;
                  # keyFile = "${LUKS_KEY_MOUNTPOINT}/${LUKS_KEY_FILENAME}";  # Due to https://github.com/nix-community/disko/issues/956 this makes setting a password at install impossible, need to set boot.initrd.luks.devices.<name>.keyFile directly to circumvent
                  preOpenCommands = ''
                    mkdir -m 0755 -p "${LUKS_KEY_MOUNTPOINT}"
                    if waitDevice "/dev/disk/by-uuid/${LUKS_KEY_DEVICE_UUID}"; then
                      mount -n -t ext4 -o ro "/dev/disk/by-uuid/${LUKS_KEY_DEVICE_UUID}" "${LUKS_KEY_MOUNTPOINT}"
                    else
                      echo "Hardware key not found."
                    fi
                  '';
                  postOpenCommands = ''
                    mountpoint -q "${LUKS_KEY_MOUNTPOINT}" && umount "${LUKS_KEY_MOUNTPOINT}"
                    [ -d "${LUKS_KEY_MOUNTPOINT}" ] && rm -rf "${LUKS_KEY_MOUNTPOINT}"
                  '';
                  fallbackToPassword = true;
                };
                additionalKeyFiles = [ "${LUKS_KEY_MOUNTPOINT}/${LUKS_KEY_FILENAME}" ];
                content = {
                  type = "btrfs";
                  extraArgs = [ "-f" ];
                  subvolumes = {
                    "/root" = {
                      mountpoint = "/";
                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };
                    "/data" = {
                      mountpoint = "/data";
                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };
                    "/docker" = {
                      mountpoint = "/var/lib/docker";
                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };
                    "/swap" = {
                      mountpoint = "/.swapvol";
                      swap.swapfile = {
                        size = "8G";
                        priority = 3;
                      };
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  };
}

```
