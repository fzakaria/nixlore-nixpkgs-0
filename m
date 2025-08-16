From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/tests/moosefs: Use autoFormat
Date: Sat, 16 Aug 2025 20:21:09 +0000
Message-ID: <434312.patch.b9057606a533@nixpkgs.nixlore.dev>
In-Reply-To: <434312@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312/commits/b9057606a5334caca626dc22277e2b85df25c04b
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/moosefs.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/moosefs.nix b/nixos/tests/moosefs.nix
index 3166d34bf14a..9b4ccba08b8a 100644
--- a/nixos/tests/moosefs.nix
+++ b/nixos/tests/moosefs.nix
@@ -22,15 +22,18 @@ let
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
 
