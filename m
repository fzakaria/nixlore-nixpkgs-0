From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/coredump: drop `with lib;`
Date: Fri, 06 Mar 2026 05:17:03 +0000
Message-ID: <497098.patch.b3a443cd8993@nixpkgs.nixlore.dev>
In-Reply-To: <497098@nixpkgs.nixlore.dev>
References: <497098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497098/commits/b3a443cd89930a2c864b40f4bb67b6ea28191b53
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefix `lib.` on `mkOption`, `types`, `mkIf`, `mkMerge` and `mkDefault` so the module no longer relies on `with lib;`. No behavioural change.
---
 nixos/modules/system/boot/systemd/coredump.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
index 18211b960809..c70e0004ca25 100644
--- a/nixos/modules/system/boot/systemd/coredump.nix
+++ b/nixos/modules/system/boot/systemd/coredump.nix
@@ -6,17 +6,15 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.systemd.coredump;
   systemd = config.systemd.package;
 in
 {
   options = {
-    systemd.coredump.enable = mkOption {
+    systemd.coredump.enable = lib.mkOption {
       default = true;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Whether core dumps should be processed by
         {command}`systemd-coredump`. If disabled, core dumps
@@ -24,9 +22,9 @@ in
       '';
     };
 
-    systemd.coredump.extraConfig = mkOption {
+    systemd.coredump.extraConfig = lib.mkOption {
       default = "";
-      type = types.lines;
+      type = lib.types.lines;
       example = "Storage=journal";
       description = ''
         Extra config options for systemd-coredump. See {manpage}`coredump.conf(5)` man page
@@ -35,9 +33,9 @@ in
     };
   };
 
-  config = mkMerge [
+  config = lib.mkMerge [
 
-    (mkIf cfg.enable {
+    (lib.mkIf cfg.enable {
       systemd.additionalUpstreamSystemUnits = [
         "systemd-coredump.socket"
         "systemd-coredump@.service"
@@ -76,8 +74,8 @@ in
       users.groups.systemd-coredump = { };
     })
 
-    (mkIf (!cfg.enable) {
-      boot.kernel.sysctl."kernel.core_pattern" = mkDefault "core";
+    (lib.mkIf (!cfg.enable) {
+      boot.kernel.sysctl."kernel.core_pattern" = lib.mkDefault "core";
     })
 
   ];
