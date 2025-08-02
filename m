From: "Dan Theriault" <dan@theriault.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/borgmatic: add btrfs hook support
Date: Sat, 02 Aug 2025 19:43:16 +0000
Message-ID: <430453.patch.a53d43fb40c9@nixpkgs.nixlore.dev>
In-Reply-To: <430453@nixpkgs.nixlore.dev>
References: <430453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430453/commits/a53d43fb40c9a34e4474c62a200949bb15b4acfe
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 9d99611cb1ec..f1f4d2bc8f43 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -57,6 +57,7 @@ let
     });
 
   requireZfs = s: s ? zfs;
+  requireBtrfs = s: s ? btrfs;
 
   repository =
     with lib.types;
@@ -128,7 +129,9 @@ let
     requireSudo cfg.settings || lib.any requireSudo (lib.attrValues cfg.configurations);
   anycfgRequiresZfs =
     requireZfs cfg.settings || lib.any requireZfs (lib.attrValues cfg.configurations);
-  anycfgSnapshots = anycfgRequiresZfs;
+  anycfgRequiresBtrfs =
+    requireBtrfs cfg.settings || lib.any requireBtrfs (lib.attrValues cfg.configurations);
+  anycfgSnapshots = anycfgRequiresZfs || anycfgRequiresBtrfs;
 in
 {
   options.services.borgmatic = {
@@ -194,7 +197,8 @@ in
         pkgs.coreutils
       ]
       ++ lib.optional anycfgSnapshots pkgs.util-linux
-      ++ lib.optional anycfgRequiresZfs config.boot.zfs.package;
+      ++ lib.optional anycfgRequiresZfs config.boot.zfs.package
+      ++ lib.optional anycfgRequiresBtrfs pkgs.btrfs-progs;
 
       systemd.services.borgmatic.serviceConfig = lib.mkMerge [
         (lib.mkIf anycfgRequiresSudo {
