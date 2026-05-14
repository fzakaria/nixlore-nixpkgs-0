From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] yaziPlugins: support finalAttrs pattern
Date: Thu, 14 May 2026 13:56:29 +0000
Message-ID: <520106.patch.bcf71190d6c5@nixpkgs.nixlore.dev>
In-Reply-To: <520106@nixpkgs.nixlore.dev>
References: <520106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520106/commits/bcf71190d6c57e95377ec09abc148f6d60d9043c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/default.nix | 36 +++++++++++++-----------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
index 95a96de7c653..e028c313b148 100644
--- a/pkgs/by-name/ya/yazi/plugins/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/default.nix
@@ -8,21 +8,23 @@ let
   root = ./.;
   updateScript = ./update.py;
 
-  mkYaziPlugin =
-    args@{
-      pname,
-      src,
-      meta ? { },
-      installPhase ? null,
-      ...
-    }:
-    let
-      # Extract the plugin name from pname (removing .yazi suffix if present)
-      pluginName = lib.removeSuffix ".yazi" pname;
-    in
-    stdenvNoCC.mkDerivation (
-      args
-      // {
+  mkYaziPlugin = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        pname,
+        src,
+        meta ? { },
+        installPhase ? null,
+        ...
+      }@args:
+      let
+        # Extract the plugin name from pname (removing .yazi suffix if present)
+        pluginName = lib.removeSuffix ".yazi" pname;
+      in
+      {
         installPhase =
           if installPhase != null then
             installPhase
@@ -66,8 +68,8 @@ let
             supportedFeatures = [ "commit" ];
           };
         };
-      }
-    );
+      };
+  };
 
   call = name: callPackage (root + "/${name}") { inherit mkYaziPlugin; };
 in
