From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/tests/snapper: Use autoFormat
Date: Sat, 16 Aug 2025 20:21:12 +0000
Message-ID: <434312.patch.bb51c2d8fe4b@nixpkgs.nixlore.dev>
In-Reply-To: <434312@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312/commits/bb51c2d8fe4ba70d5400932f625c1e828708a60c
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/snapper.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/snapper.nix b/nixos/tests/snapper.nix
index 4a03b85cc71d..b8a86c51d694 100644
--- a/nixos/tests/snapper.nix
+++ b/nixos/tests/snapper.nix
@@ -5,16 +5,18 @@
   nodes.machine =
     { pkgs, lib, ... }:
     {
-      boot.initrd.postDeviceCommands = ''
-        ${pkgs.btrfs-progs}/bin/mkfs.btrfs -f -L aux /dev/vdb
-      '';
-
-      virtualisation.emptyDiskImages = [ 4096 ];
+      virtualisation.emptyDiskImages = [
+        {
+          size = 4096;
+          driveConfig.deviceExtraOpts.serial = "aux";
+        }
+      ];
 
       virtualisation.fileSystems = {
         "/home" = {
-          device = "/dev/disk/by-label/aux";
+          device = "/dev/disk/by-id/virtio-aux";
           fsType = "btrfs";
+          autoFormat = true;
         };
       };
       services.snapper.configs.home.SUBVOLUME = "/home";
