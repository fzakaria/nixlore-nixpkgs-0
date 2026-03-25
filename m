From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/calibre-web: add split book directory to config
Date: Wed, 25 Mar 2026 05:36:50 +0000
Message-ID: <503263.patch.6c5919b458cb@nixpkgs.nixlore.dev>
In-Reply-To: <503263@nixpkgs.nixlore.dev>
References: <503263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503263/commits/6c5919b458cbd626ba7f87965a382aca3b18377d
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calibre-web has a configuration option that allows a user to store books in a different directory than the calibre library. This adds a config option to specify that and adds it to the service's ReadWritePaths.
---
 .../modules/services/web-apps/calibre-web.nix | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index 5eb2d452f79f..f3da6987a9d9 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -85,6 +85,14 @@ in
           '';
         };
 
+        calibreSplitBookDirectory = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = ''
+            Path to directory to store ebook files.
+          '';
+        };
+
         enableBookConversion = mkOption {
           type = types.bool;
           default = false;
@@ -150,6 +158,10 @@ in
           ++ optional (
             cfg.options.calibreLibrary != null
           ) "config_calibre_dir = '${cfg.options.calibreLibrary}'"
+          ++ optionals (cfg.options.calibreSplitBookDirectory != null) [
+            "config_calibre_split = true"
+            "config_calibre_split_dir = '${cfg.options.calibreSplitBookDirectory}'"
+          ]
           ++ optionals cfg.options.enableBookConversion [
             "config_converterpath = '${cfg.calibrePackage}/bin/ebook-convert'"
             "config_binariesdir = '${cfg.calibrePackage}/bin/'"
@@ -179,6 +191,9 @@ in
             + optionalString (cfg.options.calibreLibrary != null) ''
               test -f "${cfg.options.calibreLibrary}/metadata.db" || { echo "Invalid Calibre library"; exit 1; }
             ''
+            + optionalString (cfg.options.calibreSplitBookDirectory != null) ''
+              test -d "${cfg.options.calibreSplitBookDirectory}" || { echo "Invalid Calibre split book directory"; exit 1; }
+            ''
           );
 
           ExecStart = "${calibreWebCmd} -i ${cfg.listen.ip}";
@@ -191,7 +206,10 @@ in
           ProtectSystem = "strict";
           ReadWritePaths =
             lib.optional (lib.hasPrefix "/" cfg.dataDir) cfg.dataDir
-            ++ lib.optional (cfg.options.calibreLibrary != null) cfg.options.calibreLibrary;
+            ++ lib.optional (cfg.options.calibreLibrary != null) cfg.options.calibreLibrary
+            ++ lib.optional (
+              cfg.options.calibreSplitBookDirectory != null
+            ) cfg.options.calibreSplitBookDirectory;
           PrivateTmp = true;
           PrivateDevices = true;
           PrivateIPC = true;
