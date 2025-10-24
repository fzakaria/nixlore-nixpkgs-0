From: "Zhaith Izaliel" <zhaith.izaliel@ethereal-edelweiss.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iio-niri: move from programs to services/misc
Date: Fri, 24 Oct 2025 12:29:15 +0000
Message-ID: <455219.patch.0e6c2a2595ad@nixpkgs.nixlore.dev>
In-Reply-To: <455219@nixpkgs.nixlore.dev>
References: <455219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455219/commits/0e6c2a2595ad24da85b1086cb228ae931daabcec
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module was wrongly put in programs following PR #454551 and we didn't catch it during review. This commit fixes that issue so the path is compliant to the guidelines.
---
 nixos/modules/module-list.nix            |  2 +-
 nixos/modules/programs/iio-niri.nix      | 59 ------------------------
 nixos/modules/services/misc/iio-niri.nix | 59 ++++++++++++++++++++++++
 3 files changed, 60 insertions(+), 60 deletions(-)
 delete mode 100644 nixos/modules/programs/iio-niri.nix
 create mode 100644 nixos/modules/services/misc/iio-niri.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2f84328f30d4..4d37bdd41875 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -240,7 +240,6 @@
   ./programs/iay.nix
   ./programs/iftop.nix
   ./programs/iio-hyprland.nix
-  ./programs/iio-niri.nix
   ./programs/immersed.nix
   ./programs/iotop.nix
   ./programs/java.nix
@@ -857,6 +856,7 @@
   ./services/misc/heisenbridge.nix
   ./services/misc/homepage-dashboard.nix
   ./services/misc/ihaskell.nix
+  ./services/misc/iio-niri.nix
   ./services/misc/input-remapper.nix
   ./services/misc/invidious-router.nix
   ./services/misc/irkerd.nix
diff --git a/nixos/modules/programs/iio-niri.nix b/nixos/modules/programs/iio-niri.nix
deleted file mode 100644
index 2c2810b0ee0f..000000000000
--- a/nixos/modules/programs/iio-niri.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    mkOption
-    types
-    mkIf
-    getExe
-    escapeShellArgs
-    mkDefault
-    ;
-  cfg = config.services.iio-niri;
-in
-{
-  options.services.iio-niri = {
-    enable = mkEnableOption "IIO-Niri";
-
-    package = mkPackageOption pkgs "iio-niri" { };
-
-    niriUnit = mkOption {
-      type = types.nonEmptyStr;
-      default = "niri.service";
-      description = "The Niri **user** service unit to bind IIO-Niri's **user** service unit to.";
-    };
-
-    extraArgs = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      description = "Extra arguments to pass to IIO-Niri.";
-    };
-  };
-
-  config = mkIf cfg.enable {
-    hardware.sensor.iio.enable = mkDefault true;
-
-    environment.systemPackages = [ cfg.package ];
-
-    systemd.user.services.iio-niri = {
-      description = "IIO-Niri";
-      wantedBy = [ cfg.niriUnit ];
-      bindsTo = [ cfg.niriUnit ];
-      partOf = [ cfg.niriUnit ];
-      after = [ cfg.niriUnit ];
-      serviceConfig = {
-        Type = "simple";
-        ExecStart = "${getExe cfg.package} ${escapeShellArgs cfg.extraArgs}";
-        Restart = "on-failure";
-      };
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [ zhaithizaliel ];
-}
diff --git a/nixos/modules/services/misc/iio-niri.nix b/nixos/modules/services/misc/iio-niri.nix
new file mode 100644
index 000000000000..2c2810b0ee0f
--- /dev/null
+++ b/nixos/modules/services/misc/iio-niri.nix
@@ -0,0 +1,59 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    mkIf
+    getExe
+    escapeShellArgs
+    mkDefault
+    ;
+  cfg = config.services.iio-niri;
+in
+{
+  options.services.iio-niri = {
+    enable = mkEnableOption "IIO-Niri";
+
+    package = mkPackageOption pkgs "iio-niri" { };
+
+    niriUnit = mkOption {
+      type = types.nonEmptyStr;
+      default = "niri.service";
+      description = "The Niri **user** service unit to bind IIO-Niri's **user** service unit to.";
+    };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "Extra arguments to pass to IIO-Niri.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    hardware.sensor.iio.enable = mkDefault true;
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.user.services.iio-niri = {
+      description = "IIO-Niri";
+      wantedBy = [ cfg.niriUnit ];
+      bindsTo = [ cfg.niriUnit ];
+      partOf = [ cfg.niriUnit ];
+      after = [ cfg.niriUnit ];
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${getExe cfg.package} ${escapeShellArgs cfg.extraArgs}";
+        Restart = "on-failure";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ zhaithizaliel ];
+}
