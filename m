From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/fw-fanctrl: rename config to settings per RFC42
Date: Sun, 31 May 2026 12:11:48 +0000
Message-ID: <526318.patch.bd19c24461a5@nixpkgs.nixlore.dev>
In-Reply-To: <526318@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318/commits/bd19c24461a5c74f54229e4f102a8f02102c1d23
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fw-fanctrl.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index a6a58eb696fb..2321a16ff3c4 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -6,15 +6,23 @@
 }:
 let
   inherit (lib) types mkOption;
+  settingsFormat = pkgs.formats.json { };
   cfg = config.hardware.fw-fanctrl;
 in
 {
   imports = [
-    (lib.mkRemovedOptionModule [
-      "hardware"
-      "fw-fanctrl"
-      "ectoolPackage"
-    ] "This option was removed. Use `hardware.fw-fanctrl.frameworkToolPackage` instead.")
+    (lib.mkRemovedOptionModule
+      [
+        "hardware"
+        "fw-fanctrl"
+        "ectoolPackage"
+      ]
+      "This option was removed due to depency changes. Use `hardware.fw-fanctrl.frameworkToolPackage` instead."
+    )
+    (lib.mkRenamedOptionModule
+      [ "hardware" "fw-fanctrl" "config" ]
+      [ "hardware" "fw-fanctrl" "settings" ]
+    )
   ];
 
   options.hardware.fw-fanctrl = {
@@ -39,8 +47,7 @@ in
         Set this to false if you only want to see your own strategies defined with `hardware.fw-fanctrl.config.strategies`
       '';
     };
-
-    config = mkOption {
+    settings = mkOption {
       default = { };
       description = ''
         Additional config entries for the fw-fanctrl service (documentation: <https://github.com/TamtamHero/fw-fanctrl/blob/main/doc/configuration.md>)
@@ -67,6 +74,7 @@ in
             '';
             type = types.attrsOf (
               types.submodule {
+                freeformType = types.attrsOf settingsFormat.type;
                 options = {
                   fanSpeedUpdateFrequency = mkOption {
                     type = types.ints.unsigned;
@@ -85,6 +93,7 @@ in
                     description = "How should the speed curve look like";
                     type = types.listOf (
                       types.submodule {
+                        freeformType = types.attrsOf settingsFormat.type;
                         options = {
                           temp = mkOption {
                             type = types.either types.float types.int;
@@ -112,7 +121,6 @@ in
 
   config =
     let
-
       userConfig = settingsFormat.generate "user.json" cfg.settings;
       finalConfig =
         if cfg.keepDefaultStrategies then
