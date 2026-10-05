From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multios-usb: init at 0.14.2
Date: Mon, 05 Oct 2026 04:53:53 +0000
Message-ID: <563389.c5988350034@nixpkgs.nixlore.dev>
In-Reply-To: <563389@nixpkgs.nixlore.dev>
References: <563389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563389#issuecomment-5988350034
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj
`boot.initrd.systemd.enable = false;` won't break. NixOS won't remove it until `findiso` support in `systemd-initrd` is implemented in upstream nixpkgs. And by that time, you won't need to add `boot.initrd.systemd.enable = false;` anymore.

NixOS initrd does not bundle the exfat kernel module. That's why you had to use FAT32, which in turn required `--no-same-owner`. Instead of going through all that hassle, add these three lines to your ISO config:
```nix
boot.initrd.availableKernelModules = [ "exfat" ];
boot.initrd.kernelModules = [ "exfat" ];
boot.initrd.supportedFilesystems = [ "exfat" ];
```

If you still want to keep systemd and skip deprecation warnings, here's what's working for me (with AI assistance):
```nix
  outputs =
    {
      nixpkgs,
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      findAndLoopIso = pkgs.writeShellScript "find-and-loop-iso" ''
        PATH="${pkgs.lib.makeBinPath [ pkgs.util-linux pkgs.coreutils pkgs.systemd ]}:$PATH"

        # Extract findiso argument passed from GRUB
        findiso=""
        for arg in $(cat /proc/cmdline); do
        case "$arg" in
            findiso=*) findiso="''${arg#findiso=}" ;;
        esac
        done

        echo "[loopback-iso-finder] Searching for ISO (findiso='$findiso')..."

        # Poll for up to 15 seconds to allow USB devices to enumerate
        for attempt in $(seq 1 15); do
        for dev in /dev/sd[a-z][0-9]* /dev/nvme[0-9]*n[0-9]*p[0-9]* /dev/mmcblk[0-9]*p[0-9]*; do
            [ -b "$dev" ] || continue
            mkdir -p /run/loopback-host
            if mount -o ro "$dev" /run/loopback-host 2>/dev/null; then
            target=""
            if [ -n "$findiso" ] && [ -f "/run/loopback-host$findiso" ]; then
                target="/run/loopback-host$findiso"
            else
                target=$(ls /run/loopback-host/ISOs/nixos-*.iso /run/loopback-host/nixos-*.iso 2>/dev/null | head -n 1)
            fi

            if [ -n "$target" ] && [ -f "$target" ]; then
                echo "[loopback-iso-finder] Found $target on $dev. Attaching loop device..."
                losetup -fP "$target"
                udevadm settle || true
                exit 0
            fi
            umount /run/loopback-host 2>/dev/null
            fi
        done
        sleep 1
        done

        echo "[loopback-iso-finder] Warning: Could not locate ISO file after 15 seconds."
        exit 0
    '';
    in
    {
      nixosConfigurations.iso = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          # Use calamares for the graphical installer GUI instead of minimal TTY:
          "${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
          # (Or use installation-cd-minimal.nix if you only want the text console)

          ({ pkgs, ... }: {
            # Ensure the kernel has exfat drivers loaded for /dev/sdb2
            boot.initrd.availableKernelModules = [ "exfat" ];
            boot.initrd.kernelModules = [ "exfat" ];
            boot.initrd.supportedFilesystems = [ "exfat" ];

            boot.initrd.systemd = {
              enable = true;

              # Pull the script, bash, util-linux, and coreutils closures into initrd
              storePaths = [ findAndLoopIso ];

              services.loopback-iso-finder = {
                description = "Loop-mount ISO file from GRUB findiso";
                wantedBy = [ "initrd.target" ];
                before = [ "sysroot.mount" "sysroot-iso.mount" ];
                after = [ "systemd-udevd.service" ];
                unitConfig.DefaultDependencies = false;
                serviceConfig = {
                  Type = "oneshot";
                  RemainAfterExit = true;
                  ExecStart = "${findAndLoopIso}";
                };
              };
            };
          })
        ];
      };
    };
```
