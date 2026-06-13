From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] nixos/netbox: add option for environment files
Date: Sat, 13 Jun 2026 19:52:10 +0000
Message-ID: <531455.patch.1a8e82de9861@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455/commits/1a8e82de98615962b8e3e304f315d8b2055305b4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is relevant to pass secrets that are read from custom code in
extraConfig.

As these secrets are then read for every configuration.py consumer this
also affects netbox-manage.
---
 nixos/modules/services/web-apps/netbox.nix | 41 ++++++++++++++++------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index e9956b3e927d..214313b46321 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -62,20 +62,29 @@ let
       {
         inherit (cfg) plugins;
       };
-  netboxManageScript =
-    with pkgs;
-    (writeScriptBin "netbox-manage" ''
-      #!${stdenv.shell}
+
+  netboxManageScript = (
+    pkgs.writeShellScriptBin "netbox-manage" ''
+      set -a
+      ${lib.concatMapStringsSep "\n" (envFile: ''
+        . "${envFile}"
+      '') cfg.environmentFiles}
+      set +a
       export PYTHONPATH=${pkg.pythonPath}
       case "$(whoami)" in
-      "root")
-        ${util-linux}/bin/runuser -u netbox -- ${pkg}/bin/netbox "$@";;
-      "netbox")
-        ${pkg}/bin/netbox "$@";;
-      *)
-        echo "This must be run by either by root 'netbox' user"
+        "root")
+          ${lib.getExe' pkgs.util-linux "runuser"} ${lib.cli.toCommandLineShellGNU { } {
+            preserve-environment = true;
+            user = "netbox";
+          }} -- ${pkg}/bin/netbox "$@";;
+        "netbox")
+          exec ${pkg}/bin/netbox "$@";;
+        *)
+          echo "This must be run by either the root or the 'netbox' user." >&2
+          exit 1
       esac
-    '');
+    ''
+  );
 
 in
 {
@@ -113,6 +122,15 @@ in
       '';
     };
 
+    environmentFiles = mkOption {
+      type = with lib.types; listOf path;
+      default = [ ];
+      description = ''
+        Environment files loaded into all NetBox services and consumable in
+        {option}`services.netbox.extraConfig`.
+      '';
+    };
+
     settings = lib.mkOption {
       description = ''
         Configuration options to set in `configuration.py`.
@@ -396,6 +414,7 @@ in
           StateDirectoryMode = "0750";
           Restart = "on-failure";
           RestartSec = 30;
+          EnvironmentFile = cfg.environmentFiles;
         };
       in
       {
