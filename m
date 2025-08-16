From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/tests/hardened: Use autoFormat
Date: Sat, 16 Aug 2025 20:21:08 +0000
Message-ID: <434312.patch.dc4a8f961ae3@nixpkgs.nixlore.dev>
In-Reply-To: <434312@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312/commits/dc4a8f961ae3c9de85284d8d9a6850280d64f998
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hardened.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
index 5a11b0a90567..f025e85e3821 100644
--- a/nixos/tests/hardened.nix
+++ b/nixos/tests/hardened.nix
@@ -24,14 +24,17 @@
       imports = [ ../modules/profiles/hardened.nix ];
       environment.memoryAllocator.provider = "graphene-hardened";
       nix.settings.sandbox = false;
-      virtualisation.emptyDiskImages = [ 4096 ];
-      boot.initrd.postDeviceCommands = ''
-        ${pkgs.dosfstools}/bin/mkfs.vfat -n EFISYS /dev/vdb
-      '';
+      virtualisation.emptyDiskImages = [
+        {
+          size = 4096;
+          driveConfig.deviceExtraOpts.serial = "deferred";
+        }
+      ];
       virtualisation.fileSystems = {
-        "/efi" = {
-          device = "/dev/disk/by-label/EFISYS";
+        "/deferred" = {
+          device = "/dev/disk/by-id/virtio-deferred";
           fsType = "vfat";
+          autoFormat = true;
           options = [ "noauto" ];
         };
       };
@@ -87,10 +90,9 @@
 
       # Test deferred mount
       with subtest("Deferred mounts work"):
-          machine.fail("mountpoint -q /efi")  # was deferred
-          machine.execute("mkdir -p /efi")
-          machine.succeed("mount /dev/disk/by-label/EFISYS /efi")
-          machine.succeed("mountpoint -q /efi")  # now mounted
+          machine.fail("mountpoint -q /deferred")  # was deferred
+          machine.systemctl("start deferred.mount")
+          machine.succeed("mountpoint -q /deferred")  # now mounted
 
 
       # Test Nix dæmon usage
