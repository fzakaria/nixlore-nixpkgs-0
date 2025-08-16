From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/tests/swap-file-btrfs: Use autoFormat
Date: Sat, 16 Aug 2025 20:21:13 +0000
Message-ID: <434312.patch.328b6d874bd3@nixpkgs.nixlore.dev>
In-Reply-To: <434312@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312/commits/328b6d874bd3c7fb4b9a327e73b1af072a41de44
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/swap-file-btrfs.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/swap-file-btrfs.nix b/nixos/tests/swap-file-btrfs.nix
index d074a781ce0a..620639ae893f 100644
--- a/nixos/tests/swap-file-btrfs.nix
+++ b/nixos/tests/swap-file-btrfs.nix
@@ -5,20 +5,18 @@
   meta.maintainers = with lib.maintainers; [ oxalica ];
 
   nodes.machine =
-    { pkgs, ... }:
+    { config, pkgs, ... }:
     {
       virtualisation.useDefaultFilesystems = false;
 
       virtualisation.rootDevice = "/dev/vda";
 
-      boot.initrd.postDeviceCommands = ''
-        ${pkgs.btrfs-progs}/bin/mkfs.btrfs --label root /dev/vda
-      '';
-
+      boot.initrd.systemd.enable = true;
       virtualisation.fileSystems = {
         "/" = {
-          device = "/dev/disk/by-label/root";
+          device = config.virtualisation.rootDevice;
           fsType = "btrfs";
+          autoFormat = true;
         };
       };
 
