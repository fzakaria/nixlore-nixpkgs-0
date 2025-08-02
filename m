From: "Dan Theriault" <dan@theriault.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/borgmatic: add lvm hook support
Date: Sat, 02 Aug 2025 19:43:17 +0000
Message-ID: <430453.patch.f2689c02fa83@nixpkgs.nixlore.dev>
In-Reply-To: <430453@nixpkgs.nixlore.dev>
References: <430453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430453/commits/f2689c02fa830a49fa9a528b0369043812cfbfad
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index f1f4d2bc8f43..772ca5c740f5 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -58,6 +58,7 @@ let
 
   requireZfs = s: s ? zfs;
   requireBtrfs = s: s ? btrfs;
+  requireLvm = s: s ? lvm;
 
   repository =
     with lib.types;
@@ -131,7 +132,9 @@ let
     requireZfs cfg.settings || lib.any requireZfs (lib.attrValues cfg.configurations);
   anycfgRequiresBtrfs =
     requireBtrfs cfg.settings || lib.any requireBtrfs (lib.attrValues cfg.configurations);
-  anycfgSnapshots = anycfgRequiresZfs || anycfgRequiresBtrfs;
+  anycfgRequiresLvm =
+    requireLvm cfg.settings || lib.any requireLvm (lib.attrValues cfg.configurations);
+  anycfgSnapshots = anycfgRequiresZfs || anycfgRequiresBtrfs || anycfgRequiresLvm;
 in
 {
   options.services.borgmatic = {
@@ -198,7 +201,8 @@ in
       ]
       ++ lib.optional anycfgSnapshots pkgs.util-linux
       ++ lib.optional anycfgRequiresZfs config.boot.zfs.package
-      ++ lib.optional anycfgRequiresBtrfs pkgs.btrfs-progs;
+      ++ lib.optional anycfgRequiresBtrfs pkgs.btrfs-progs
+      ++ lib.optional anycfgRequiresLvm pkgs.lvm2;
 
       systemd.services.borgmatic.serviceConfig = lib.mkMerge [
         (lib.mkIf anycfgRequiresSudo {
@@ -227,6 +231,10 @@ in
           ];
           ReadWritePaths = [ "/etc/zfs" ];
         })
+        (lib.mkIf anycfgRequiresLvm {
+          PrivateDevices = false;
+          CapabilityBoundingSet = [ "CAP_DAC_OVERRIDE" ];
+        })
       ];
 
       # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
