From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/modules: init 0wm program
Date: Tue, 24 Nov 2026 11:32:31 +0000
Message-ID: <592528.patch.25ef8e51f587@nixpkgs.nixlore.dev>
In-Reply-To: <592528@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528/commits/25ef8e51f587527b219e2a97135f80bb2e156418
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated and adapted from:
https://github.com/ngi-nix/ngipkgs/blob/e743e792ea/projects/0WM/programs/0wm-client/module.nix
---
 nixos/modules/module-list.nix  |  1 +
 nixos/modules/programs/0wm.nix | 63 ++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/programs/0wm.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3ed6d9b1055f..e63d7bf53d89 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -162,6 +162,7 @@
   ./misc/passthru.nix
   ./misc/version.nix
   ./misc/wordlist.nix
+  ./programs/0wm.nix
   ./programs/_1password-gui.nix
   ./programs/_1password.nix
   ./programs/alvr.nix
diff --git a/nixos/modules/programs/0wm.nix b/nixos/modules/programs/0wm.nix
new file mode 100644
index 000000000000..517cfa1935c8
--- /dev/null
+++ b/nixos/modules/programs/0wm.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    literalExpression
+    mkOption
+    types
+    ;
+
+  cfg = config.programs.zwm-client;
+  cfgServer = config.services.zwm-server;
+
+  settingsFormat = pkgs.formats.json { };
+  configFile = settingsFormat.generate "config.json" cfg.settings;
+in
+{
+  options.programs.zwm-client = {
+    enable = lib.mkEnableOption "0wm-client";
+    package = lib.mkPackageOption pkgs "_0wm-client" { };
+
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      description = "0WM package wrapped with config file.";
+      internal = true;
+      readOnly = true;
+      visible = false;
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          api = mkOption {
+            type = types.str;
+            default = "http://${cfgServer.settings.interface}:${toString cfgServer.settings.port}";
+            defaultText = literalExpression "http://\${config.services.zwm-server.settings.interface}:\${toString config.services.zwm-server.settings.port}";
+            description = "0WM server address";
+          };
+        };
+      };
+      default = { };
+      description = "0WM config settings.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    programs.zwm-client.finalPackage = cfg.package.override {
+      inherit configFile;
+    };
+
+    environment.systemPackages = [
+      cfg.finalPackage
+
+      # TODO: hide behind a debug option?
+      pkgs._0wm-opmode
+      pkgs._0wm-server.ap-mock
+    ];
+  };
+}
