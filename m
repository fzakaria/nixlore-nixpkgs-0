From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/image/repart: nondeterminstic 2/5 of the time
Date: Thu, 02 Jul 2026 21:02:57 +0000
Message-ID: <537940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537940
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To repro, checkout c31aedc11fd11ba385baf775c3e527948fa8f065 and build `img.nix` 10 times:
```nix
let
  module =
    {
      config,
      lib,
      pkgs,
      modulesPath,
      ...
    }:
    {
      imports = [ "${modulesPath}/image/repart.nix" ];

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = false;

      fileSystems."/" = {
        device = "/dev/disk/by-partlabel/nixos";
        fsType = "ext4";
        autoResize = true;
      };
      fileSystems."/boot" = {
        device = "/dev/disk/by-partlabel/ESP";
        fsType = "vfat";
      };

      image.repart = {
        name = "nixos-tpm-arm64";
        partitions = {
          "esp" = {
            contents =
              let
                efiArch = pkgs.stdenv.hostPlatform.efiArch;
              in
              {
                "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
                  "${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
                "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
                  "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
              };
            repartConfig = {
              Type = "esp";
              Format = "vfat";
              Label = "ESP";
              SizeMinBytes = "256M";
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
    };
in
((import ./. { crossSystem = "aarch64-linux"; }).nixos module).config.system.build.image

```

You can do this with Fish as so:
```fish
for i in (seq 10); echo "iter $i"; nix-build img.nix --check &> "log-$i"; end
```

This results in 10 builds, 4 of which are nondeterminstic compared to the original; YMMV, obviously. The diffs look like this:
```diff
--- log-1	2026-07-02 16:47:40.840296899 -0400
+++ log-10	2026-07-02 16:54:57.186885286 -0400
@@ -10,11 +10,11 @@
 Pre-populating ext4 filesystem of partition root.conf to calculate minimal partition size
 Preparing to populate ext4 filesystem.
 Ready to populate ext4 filesystem.
-Formatting /build/.#repart6c156e805cf54195 as ext4
+Formatting /build/.#repart457730b2d0d87e82 as ext4
 mke2fs 1.47.4 (6-Mar-2025)
 Discarding device blocks:         0/268435456                   done                            
 Creating filesystem with 268435456 4k blocks and 67108864 inodes
-Filesystem UUID: 44e59fee-cf76-4b80-9ac1-2e65381bbef0
+Filesystem UUID: 2bd5e1eb-cd9c-47ea-bcf5-85344d369991
 Superblock backups stored on blocks: 
         32768, 98304, 163840, 229376, 294912, 819200, 884736, 1605632, 2654208, 
         4096000, 7962624, 11239424, 20480000, 23887872, 71663616, 78675968, 
@@ -26,9 +26,9 @@
 Copying files into the device: done
 Writing superblocks and filesystem accounting information:    0/8192         done
 
-/build/.#repart6c156e805cf54195 successfully formatted as ext4 (label "nixos", uuid 44e59fee-cf76-4b80-9ac1-2e65381bbef0)
+/build/.#repart457730b2d0d87e82 successfully formatted as ext4 (label "nixos", uuid 2bd5e1eb-cd9c-47ea-bcf5-85344d369991)
 Minimal partition size of ext4 filesystem of partition root.conf is 2G
-Formatting /build/.#repart6c156e805cf54195 as ext4
+Formatting /build/.#repart457730b2d0d87e82 as ext4
 mke2fs 1.47.4 (6-Mar-2025)
 Discarding device blocks:      0/540192             done                            
 Creating filesystem with 540192 4k blocks and 135184 inodes
@@ -42,20 +42,20 @@
 Copying files into the device: done
 Writing superblocks and filesystem accounting information:  0/17     done
 
-/build/.#repart6c156e805cf54195 successfully formatted as ext4 (label "nixos", uuid ff71f822-5113-48dd-bef9-a4372949e78a)
+/build/.#repart457730b2d0d87e82 successfully formatted as ext4 (label "nixos", uuid ff71f822-5113-48dd-bef9-a4372949e78a)
 Automatically determined minimal disk image size as 2.3G.
 Sized 'nixos-tpm-arm64.raw' to 2.3G.
 Applying changes to nixos-tpm-arm64.raw.
-Copying in '/build/.#repart6c156e805cf54195' (2G) on block level into future partition 1.
-Copying in of '/build/.#repart6c156e805cf54195' on block level completed.
+Copying in '/build/.#repart457730b2d0d87e82' (2G) on block level into future partition 1.
+Copying in of '/build/.#repart457730b2d0d87e82' on block level completed.
 Syncing future partition 1 contents to disk.
-Block level copying and synchronization of partition 1 complete in 4.866541s (433.5M/s).
+Block level copying and synchronization of partition 1 complete in 4.267607s (494.4M/s).
 Formatting future partition 0.
 Preparing to populate vfat filesystem.
 Ready to populate vfat filesystem.
-Formatting /build/repart-ALLrpJ as vfat
+Formatting /build/repart-gHlEhD as vfat
 mkfs.fat 4.2 (2021-01-31)
-/build/repart-ALLrpJ successfully formatted as vfat (label "ESP", uuid 793a442b)
+/build/repart-gHlEhD successfully formatted as vfat (label "ESP", uuid 793a442b)
 Successfully formatted future partition 0.
 Syncing future partition 0 contents to disk.
 Adding new partition 0 to partition table.
@@ -98,4 +98,5 @@
 removed 'repart-output.json'
 copied 'nixos-tpm-arm64.raw' -> '/nix/store/vc513znlr3b61a6ib1anyvhx5vvm8w17-nixos-tpm-arm64/nixos-tpm-arm64.raw'
 removed 'nixos-tpm-arm64.raw'
-/nix/store/vc513znlr3b61a6ib1anyvhx5vvm8w17-nixos-tpm-arm64
+error: derivation 'amx3kqjjb1jhxfwdhynlwxgscd903408-nixos-tpm-arm64.drv' may not be deterministic: outputs differ
+         output '/nix/store/vc513znlr3b61a6ib1anyvhx5vvm8w17-nixos-tpm-arm64' differs

```

cc @nikstur, @WilliButz, @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537940
