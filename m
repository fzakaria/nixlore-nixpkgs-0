From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/tests/saunafs: Use autoFormat
Date: Sat, 16 Aug 2025 20:21:11 +0000
Message-ID: <434312.patch.e2e7ac250497@nixpkgs.nixlore.dev>
In-Reply-To: <434312@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312/commits/e2e7ac25049773709e07f04003af7fdf8532f936
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/saunafs.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/saunafs.nix b/nixos/tests/saunafs.nix
index cc0c9e941372..0d89fb0c0b3b 100644
--- a/nixos/tests/saunafs.nix
+++ b/nixos/tests/saunafs.nix
@@ -20,15 +20,18 @@ let
   chunkserver =
     { pkgs, ... }:
     {
-      virtualisation.emptyDiskImages = [ 4096 ];
-      boot.initrd.postDeviceCommands = ''
-        ${pkgs.e2fsprogs}/bin/mkfs.ext4 -L data /dev/vdb
-      '';
+      virtualisation.emptyDiskImages = [
+        {
+          size = 4096;
+          driveConfig.deviceExtraOpts.serial = "data";
+        }
+      ];
 
       fileSystems = pkgs.lib.mkVMOverride {
         "/data" = {
-          device = "/dev/disk/by-label/data";
+          device = "/dev/disk/by-id/virtio-data";
           fsType = "ext4";
+          autoFormat = true;
         };
       };
 
