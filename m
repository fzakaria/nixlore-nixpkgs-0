From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/61] nixos/fs/unionfs-fuse: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:29 +0000
Message-ID: <573038.patch.2eb960b62d8a@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/2eb960b62d8a034b6a56a413524d6d36a43af8a4
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/tasks/filesystems/unionfs-fuse.nix  | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/unionfs-fuse.nix b/nixos/modules/tasks/filesystems/unionfs-fuse.nix
index 42ec9c0c50c3..88ab65d61b28 100644
--- a/nixos/modules/tasks/filesystems/unionfs-fuse.nix
+++ b/nixos/modules/tasks/filesystems/unionfs-fuse.nix
@@ -11,23 +11,6 @@
     (lib.mkIf (config.boot.initrd.supportedFilesystems.unionfs-fuse or false) {
       boot.initrd.kernelModules = [ "fuse" ];
 
-      boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-        copy_bin_and_libs ${pkgs.fuse}/sbin/mount.fuse
-        copy_bin_and_libs ${pkgs.unionfs-fuse}/bin/unionfs
-        substitute ${pkgs.unionfs-fuse}/sbin/mount.unionfs-fuse $out/bin/mount.unionfs-fuse \
-          --replace '${pkgs.bash}/bin/bash' /bin/sh \
-          --replace '${pkgs.fuse}/sbin' /bin \
-          --replace '${pkgs.unionfs-fuse}/bin' /bin
-        chmod +x $out/bin/mount.unionfs-fuse
-      '';
-
-      boot.initrd.postDeviceCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-        # Hacky!!! fuse hard-codes the path to mount
-        mkdir -p /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${pkgs.util-linux.name}-bin/bin
-        ln -s $(which mount) /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${pkgs.util-linux.name}-bin/bin
-        ln -s $(which umount) /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${pkgs.util-linux.name}-bin/bin
-      '';
-
       boot.initrd.systemd.extraBin = {
         "mount.fuse" = "${pkgs.fuse}/bin/mount.fuse";
         "unionfs" = "${pkgs.unionfs-fuse}/bin/unionfs";
