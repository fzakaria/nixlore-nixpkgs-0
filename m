From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/systemd-oomd: migrate extraConfig to systemd-respecting rfc42 settings.OOM
Date: Wed, 27 Aug 2025 11:01:17 +0000
Message-ID: <437477.patch.1f1ef6bd0859@nixpkgs.nixlore.dev>
In-Reply-To: <437477@nixpkgs.nixlore.dev>
References: <437477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437477/commits/1f1ef6bd0859099a90b916c0c7333e8539803d6a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/oomd.nix | 50 ++++++++++++++--------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
index 421190e80ed6..c69911da59a3 100644
--- a/nixos/modules/system/boot/systemd/oomd.nix
+++ b/nixos/modules/system/boot/systemd/oomd.nix
@@ -1,4 +1,9 @@
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  utils,
+  ...
+}:
 let
 
   cfg = config.systemd.oomd;
@@ -10,6 +15,7 @@ in
       [ "systemd" "oomd" "enableUserServices" ]
       [ "systemd" "oomd" "enableUserSlices" ]
     )
+    (lib.mkRenamedOptionModule [ "systemd" "oomd" "extraConfig" ] [ "systemd" "oomd" "settings" "OOM" ])
   ];
 
   options.systemd.oomd = {
@@ -23,20 +29,32 @@ in
     enableSystemSlice = lib.mkEnableOption "oomd on the system slice (`system.slice`)";
     enableUserSlices = lib.mkEnableOption "oomd on all user slices (`user@.slice`) and all user owned slices";
 
-    extraConfig = lib.mkOption {
-      type =
-        with lib.types;
-        attrsOf (oneOf [
-          str
-          int
-          bool
-        ]);
-      default = { };
-      example = lib.literalExpression ''{ DefaultMemoryPressureDurationSec = "20s"; }'';
+    settings.OOM = lib.mkOption {
       description = ''
-        Extra config options for `systemd-oomd`. See {command}`man oomd.conf`
-        for available options.
+        Settings option for systemd-oomd.
+        See {manpage}`oomd.conf(5)` for available options.
       '';
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
+        options.DefaultMemoryPressureDurationSec = lib.mkOption {
+          type = lib.types.nonEmptyStr;
+          default = "20s";
+          description = ''
+            Sets the amount of time a unit's control group needs to have exceeded memory pressure limits before systemd-oomd will take action.
+            A unit can override this value with ManagedOOMMemoryPressureDurationSec=.
+            Memory pressure limits are defined by DefaultMemoryPressureLimit= and ManagedOOMMemoryPressureLimit=.
+            Must be set to 0, or at least 1 second. Defaults to 30 seconds when unset or 0.
+
+            See {manpage}`oomd.conf(5)` for more details.
+
+            Set to default to 20s in NixOS following the default set by Fedora.
+          '';
+        };
+      };
+      default = { };
+      example = {
+        DefaultMemoryPressureLimit = "60%";
+      };
     };
   };
 
@@ -49,11 +67,7 @@ in
     systemd.services.systemd-oomd.after = [ "systemd-sysusers.service" ];
     systemd.services.systemd-oomd.wantedBy = [ "multi-user.target" ];
 
-    environment.etc."systemd/oomd.conf".text = lib.generators.toINI { } {
-      OOM = cfg.extraConfig;
-    };
-
-    systemd.oomd.extraConfig.DefaultMemoryPressureDurationSec = lib.mkDefault "20s"; # Fedora default
+    environment.etc."systemd/oomd.conf".text = utils.systemdUtils.lib.settingsToSections cfg.settings;
 
     users.users.systemd-oom = {
       description = "systemd-oomd service user";
