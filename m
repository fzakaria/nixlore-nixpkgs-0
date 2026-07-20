From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] nodejs: cleanup
Date: Mon, 20 Jul 2026 14:35:17 +0000
Message-ID: <543869.patch.d0f1b062877e@nixpkgs.nixlore.dev>
In-Reply-To: <543869@nixpkgs.nixlore.dev>
References: <543869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543869/commits/d0f1b062877e07888dec637d02aabc0d66277b8b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move allowed names to higher scope and partially apply hasPrefix.
---
 pkgs/development/web/nodejs/symlink.nix | 51 +++++++++++++------------
 1 file changed, 26 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
index 1dd0822d8db4..34d919b20f46 100644
--- a/pkgs/development/web/nodejs/symlink.nix
+++ b/pkgs/development/web/nodejs/symlink.nix
@@ -3,6 +3,31 @@
   nodejs-slim,
   symlinkJoin,
 }:
+let
+  hasDisallowedPrefix = lib.hasPrefix "__";
+  allowedNames = [
+    "override"
+    "overrideAttrs"
+    "overrideDerivation"
+    "outputs"
+    "outputName"
+    "system"
+    "type"
+
+    # Filter out arguments of `getOutput`
+    "bin"
+    "dev"
+    "include"
+    "lib"
+    "man"
+    "out"
+    "static"
+
+    # Filter out outputs that didn't exist on 25.11
+    "npm"
+    "corepack"
+  ];
+in
 (symlinkJoin {
   pname = "nodejs";
   inherit (nodejs-slim) version passthru meta;
@@ -22,31 +47,7 @@
           })
           (
             builtins.filter (
-              name:
-              !lib.strings.hasPrefix "__" name
-              && !(builtins.elem name [
-                "override"
-                "overrideAttrs"
-                "overrideDerivation"
-                "outputs"
-                "outputName"
-                "system"
-                "type"
-
-                # Filter out arguments of `getOutput`
-                "bin"
-                "dev"
-                "include"
-                "lib"
-                "man"
-                "out"
-                "static"
-
-                # Filter out outputs that didn't exist on 25.11
-                "npm"
-                "corepack"
-              ])
-              && !(builtins.hasAttr name nodejs)
+              name: !hasDisallowedPrefix name && !(builtins.elem name allowedNames) && !(nodejs ? ${name})
             ) (builtins.attrNames nodejs-slim)
           )
       ))
