From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] nixos/tests/non-default-filesystems/btrfs: Use systemd stage 1
Date: Fri, 22 Aug 2025 05:45:29 +0000
Message-ID: <435781.patch.94a06492e284@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/94a06492e2848085389bbc5242c381bc876e2265
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/non-default-filesystems.nix | 108 ++++++++++++------------
 1 file changed, 56 insertions(+), 52 deletions(-)

diff --git a/nixos/tests/non-default-filesystems.nix b/nixos/tests/non-default-filesystems.nix
index 11bf2070464f..2c578c94da53 100644
--- a/nixos/tests/non-default-filesystems.nix
+++ b/nixos/tests/non-default-filesystems.nix
@@ -34,66 +34,70 @@ with pkgs.lib;
     '';
   };
 
-  btrfs = makeTest {
-    name = "non-default-filesystems-btrfs";
-
-    nodes.machine =
-      {
-        config,
-        pkgs,
-        lib,
-        ...
-      }:
-      let
-        disk = config.virtualisation.rootDevice;
-      in
-      {
-        virtualisation.rootDevice = "/dev/vda";
-        virtualisation.useDefaultFilesystems = false;
-
-        boot.initrd.availableKernelModules = [ "btrfs" ];
-        boot.supportedFilesystems = [ "btrfs" ];
-
-        boot.initrd.postDeviceCommands = ''
-          FSTYPE=$(blkid -o value -s TYPE ${disk} || true)
-          if test -z "$FSTYPE"; then
-            modprobe btrfs
-            ${pkgs.btrfs-progs}/bin/mkfs.btrfs ${disk}
-
-            mkdir /nixos
-            mount -t btrfs ${disk} /nixos
-
-            ${pkgs.btrfs-progs}/bin/btrfs subvolume create /nixos/root
-            ${pkgs.btrfs-progs}/bin/btrfs subvolume create /nixos/home
+  btrfs =
+    let
+      disk = "/dev/vda";
+      partition = "/dev/disk/by-label/storage";
+    in
+    makeTest {
+      name = "non-default-filesystems-btrfs";
+
+      nodes.machine =
+        { ... }:
+        {
+          virtualisation.rootDevice = disk;
+          virtualisation.useDefaultFilesystems = false;
+
+          systemd.repart.partitions."00-root" = {
+            Type = "linux-generic";
+            Format = "btrfs";
+            Label = "storage";
+            Subvolumes = [
+              "/root"
+              "/home"
+            ];
+            MakeDirectories = [
+              "/root"
+              "/home"
+            ];
+          };
 
-            umount /nixos
-          fi
-        '';
+          boot.initrd.supportedFilesystems = [ "btrfs" ];
 
-        virtualisation.fileSystems = {
-          "/" = {
-            device = disk;
-            fsType = "btrfs";
-            options = [ "subvol=/root" ];
+          boot.initrd.systemd = {
+            enable = true;
+            repart = {
+              enable = true;
+              device = disk;
+              empty = "allow";
+            };
           };
 
-          "/home" = {
-            device = disk;
-            fsType = "btrfs";
-            options = [ "subvol=/home" ];
+          virtualisation.fileSystems = {
+            "/" = {
+              device = partition;
+              fsType = "btrfs";
+              options = [ "subvol=/root" ];
+            };
+
+            "/home" = {
+              device = partition;
+              fsType = "btrfs";
+              options = [ "subvol=/home" ];
+            };
           };
         };
-      };
 
-    testScript = ''
-      machine.wait_for_unit("multi-user.target")
+      testScript = ''
+        machine.wait_for_unit("multi-user.target")
 
-      with subtest("BTRFS filesystems are mounted correctly"):
-        print("output of \"grep -E '/dev/vda' /proc/mounts\":\n" + machine.execute("grep -E '/dev/vda' /proc/mounts")[1])
-        machine.succeed("grep -E '/dev/vda / btrfs rw,.*subvolid=[0-9]+,subvol=/root 0 0' /proc/mounts")
-        machine.succeed("grep -E '/dev/vda /home btrfs rw,.*subvolid=[0-9]+,subvol=/home 0 0' /proc/mounts")
-    '';
-  };
+        with subtest("BTRFS filesystems are mounted correctly"):
+          realdev = machine.succeed("realpath '${partition}'")
+          print(f"output of \"grep -E '{realdev}' /proc/mounts\":\n" + machine.execute(f"grep -E '{realdev}' /proc/mounts")[1])
+          machine.succeed(f"grep -E '{realdev} / btrfs rw,.*subvolid=[0-9]+,subvol=/root 0 0' /proc/mounts")
+          machine.succeed(f"grep -E '{realdev} /home btrfs rw,.*subvolid=[0-9]+,subvol=/home 0 0' /proc/mounts")
+      '';
+    };
 
   erofs =
     let
