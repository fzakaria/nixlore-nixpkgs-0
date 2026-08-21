From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] towards a modular service
Date: Fri, 21 Aug 2026 16:55:29 +0000
Message-ID: <555141.patch.cccd94beb82a@nixpkgs.nixlore.dev>
In-Reply-To: <555141@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141/commits/cccd94beb82a7ccdcce10d8d72ec84ee40356672
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  1 -
 nixos/modules/services/web-apps/opengist.nix | 73 -------------------
 nixos/tests/opengist.nix                     |  7 +-
 pkgs/by-name/op/opengist/package.nix         |  7 ++
 pkgs/by-name/op/opengist/service.nix         | 76 ++++++++++++++++++++
 5 files changed, 87 insertions(+), 77 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/opengist.nix
 create mode 100644 pkgs/by-name/op/opengist/service.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6b5861d1d689..d981c49c7813 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1786,7 +1786,6 @@
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/open-web-calendar.nix
   ./services/web-apps/opencloud.nix
-  ./services/web-apps/opengist.nix
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/openwebrx.nix
   ./services/web-apps/outline.nix
diff --git a/nixos/modules/services/web-apps/opengist.nix b/nixos/modules/services/web-apps/opengist.nix
deleted file mode 100644
index 5bce16d6da68..000000000000
--- a/nixos/modules/services/web-apps/opengist.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  pkgs,
-  lib,
-  config,
-  ...
-}:
-let
-  cfg = config.services.opengist;
-  settingsFormat = pkgs.formats.yaml { };
-  settingsFile = settingsFormat.generate "opengist-settings" cfg.settings;
-
-  inherit (lib)
-    getExe
-    mkEnableOption
-    mkIf
-    mkOption
-    mkPackageOption
-    ;
-  inherit (lib.types)
-    nullOr
-    path
-    submodule
-    ;
-in
-{
-  options.services.opengist = {
-    enable = mkEnableOption "opengist";
-
-    package = mkPackageOption pkgs "opengist" { };
-
-    environmentFile = mkOption {
-      type = nullOr path;
-      default = null;
-      description = ''
-        File to load as environment file.
-        See https://github.com/thomiceli/opengist/blob/master/docs/configuration/cheat-sheet.md for variable names and description.
-        Some options can be configured through both the config file (via this module) and the environment. Conflict between those two is undocumented.
-      '';
-    };
-
-    settings = mkOption {
-      type = submodule {
-        freeformType = settingsFormat.type;
-        options = {
-        };
-      };
-
-      default = { };
-
-      description = ''
-        Configuration for Opengist.
-        Supported options can be found in the [example config](https://github.com/thomiceli/opengist/blob/master/config.yml). [Most setings](https://github.com/thomiceli/opengist/blob/master/docs/configuration/cheat-sheet.md) can also be set from the environment file.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    systemd.services.opengist = {
-      description = "Self-hosted pastebin powered by Git";
-      after = [ "network-online.target" ];
-      requires = [ "network-online.target" ];
-      wantedBy = [ "multi-user.target" ];
-
-      serviceConfig = {
-        Restart = "on-failure";
-        ExecStart = "${getExe cfg.package} -c ${settingsFile}";
-        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
-      };
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [ tomasrivera ];
-}
diff --git a/nixos/tests/opengist.nix b/nixos/tests/opengist.nix
index 2db5ff16f8fe..77ffc87cc4fc 100644
--- a/nixos/tests/opengist.nix
+++ b/nixos/tests/opengist.nix
@@ -1,11 +1,12 @@
 { lib, ... }:
 {
+  _class = "nixosTest";
   name = "opengist";
   meta.maintainers = with lib.maintainers; [ tomasrivera ];
 
-  nodes.machine = { ... }: {
-    services.opengist = {
-      enable = true;
+  nodes.machine = { pkgs, ... }: {
+    system.services."opengist" = {
+      imports = [ pkgs.opengist.services.default ];
       settings = {
         opengist-home = "/tmp/test";
       };
diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 64c9ab79dcf2..95ccb4deee78 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -10,6 +10,7 @@
   writableTmpDirAsHomeHook,
   makeWrapper,
   nixosTests,
+  pkgs,
 }:
 
 buildGoModule (finalAttrs: {
@@ -88,6 +89,12 @@ buildGoModule (finalAttrs: {
     inherit (finalAttrs) frontend;
     updateScript = ./update.sh;
     tests = nixosTests.opengist;
+    services.default = {
+      imports = [
+        (lib.modules.importApply ./service.nix { inherit pkgs; })
+      ];
+      opengist.package = lib.mkDefault finalAttrs.finalPackage;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/op/opengist/service.nix b/pkgs/by-name/op/opengist/service.nix
new file mode 100644
index 000000000000..5bbbd390ad48
--- /dev/null
+++ b/pkgs/by-name/op/opengist/service.nix
@@ -0,0 +1,76 @@
+# Non-module dependencies (`importApply`)
+{ pkgs }:
+
+# Service module
+{
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.opengist;
+  settingsFormat = pkgs.formats.yaml { };
+  settingsFile = settingsFormat.generate "opengist-settings" cfg.settings;
+
+  inherit (lib)
+    getExe
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+  inherit (lib.types)
+    nullOr
+    path
+    submodule
+    ;
+in
+{
+  _class = "service";
+  options = {
+    opengist = {
+      package = mkPackageOption pkgs "opengist" { };
+
+      environmentFile = mkOption {
+        type = nullOr path;
+        default = null;
+        description = ''
+          File to load as environment file.
+          See https://github.com/thomiceli/opengist/blob/master/docs/configuration/cheat-sheet.md for variable names and description.
+          Some options can be configured through both the config file (via this module) and the environment. Conflict between those two is undocumented.
+        '';
+      };
+
+      settings = mkOption {
+        type = submodule {
+          freeformType = settingsFormat.type;
+          options = {
+          };
+        };
+
+        default = { };
+
+        description = ''
+          Configuration for Opengist.
+          Supported options can be found in the [example config](https://github.com/thomiceli/opengist/blob/master/config.yml). [Most setings](https://github.com/thomiceli/opengist/blob/master/docs/configuration/cheat-sheet.md) can also be set from the environment file.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.opengist = {
+      description = "Self-hosted pastebin powered by Git";
+      after = [ "network-online.target" ];
+      requires = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Restart = "on-failure";
+        ExecStart = "${getExe cfg.package} -c ${settingsFile}";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ tomasrivera ];
+}
