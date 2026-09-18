From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] rPackages: use lib.genAttrs
Date: Fri, 18 Sep 2026 18:58:49 +0000
Message-ID: <564688.patch.cc4c84c2fc5a@nixpkgs.nixlore.dev>
In-Reply-To: <564688@nixpkgs.nixlore.dev>
References: <564688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564688/commits/cc4c84c2fc5aca310b79150d1ab95e8c96ef4212
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 66 +++++++++++---------------
 1 file changed, 27 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e8e29161186e..fc3d60078b25 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -237,15 +237,12 @@ let
   # }
   overrideRequireX =
     packageNames: old:
-    let
-      nameValuePairs = map (name: {
-        inherit name;
-        value = (builtins.getAttr name old).override {
-          requireX = true;
-        };
-      }) packageNames;
-    in
-    builtins.listToAttrs nameValuePairs;
+    lib.genAttrs packageNames (
+      name:
+      old.${name}.override {
+        requireX = true;
+      }
+    );
 
   # Overrides package definition requiring a home directory to install or to
   # run tests.
@@ -267,18 +264,15 @@ let
   # }
   overrideRequireHome =
     packageNames: old:
-    let
-      nameValuePairs = map (name: {
-        inherit name;
-        value = (builtins.getAttr name old).overrideAttrs (oldAttrs: {
-          preInstall = ''
-            ${oldAttrs.preInstall or ""}
-            export HOME=$(mktemp -d)
-          '';
-        });
-      }) packageNames;
-    in
-    builtins.listToAttrs nameValuePairs;
+    lib.genAttrs packageNames (
+      name:
+      old.${name}.overrideAttrs (oldAttrs: {
+        preInstall = ''
+          ${oldAttrs.preInstall or ""}
+          export HOME=$(mktemp -d)
+        '';
+      })
+    );
 
   # Overrides package definition to skip check.
   # For example,
@@ -296,15 +290,12 @@ let
   # }
   overrideSkipCheck =
     packageNames: old:
-    let
-      nameValuePairs = map (name: {
-        inherit name;
-        value = (builtins.getAttr name old).override {
-          doCheck = false;
-        };
-      }) packageNames;
-    in
-    builtins.listToAttrs nameValuePairs;
+    lib.genAttrs packageNames (
+      name:
+      old.${name}.override {
+        doCheck = false;
+      }
+    );
 
   # Overrides package definition to mark it broken.
   # For example,
@@ -322,15 +313,12 @@ let
   # }
   overrideBroken =
     packageNames: old:
-    let
-      nameValuePairs = map (name: {
-        inherit name;
-        value = (builtins.getAttr name old).override {
-          broken = true;
-        };
-      }) packageNames;
-    in
-    builtins.listToAttrs nameValuePairs;
+    lib.genAttrs packageNames (
+      name:
+      old.${name}.override {
+        broken = true;
+      }
+    );
 
   defaultOverrides =
     old: new:
