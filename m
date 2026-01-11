From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGraalvm{,Product}: uncurse
Date: Sun, 11 Jan 2026 21:06:53 +0000
Message-ID: <479146.patch.140577846e12@nixpkgs.nixlore.dev>
In-Reply-To: <479146@nixpkgs.nixlore.dev>
References: <479146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479146/commits/140577846e12f9f50432cb42ccde48387f539865
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../community-edition/buildGraalvm.nix        | 66 +++++--------------
 .../community-edition/buildGraalvmProduct.nix | 44 +++++--------
 .../development/compilers/graalvm/default.nix |  4 +-
 3 files changed, 36 insertions(+), 78 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index d65b4775fae4..a3ade8a49256 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -20,6 +20,8 @@
   libxext,
   libx11,
   zlib,
+}:
+{
   # extra params
   extraCLibs ? [ ],
   gtkSupport ? stdenv.hostPlatform.isLinux,
@@ -29,34 +31,9 @@
 
 let
   extraArgs = removeAttrs args [
-    "lib"
-    "stdenv"
-    "alsa-lib"
-    "autoPatchelfHook"
-    "cairo"
-    "cups"
-    "darwin"
-    "darwinMinVersionHook"
-    "fontconfig"
-    "glib"
-    "glibc"
-    "gtk3"
-    "makeWrapper"
-    "musl"
-    "runCommandCC"
-    "setJavaClassPath"
-    "unzip"
-    "libxtst"
-    "libxrender"
-    "libxi"
-    "libxext"
-    "libx11"
-    "zlib"
     "extraCLibs"
     "gtkSupport"
     "useMusl"
-    "passthru"
-    "meta"
   ];
 
   cLibs = lib.optionals stdenv.hostPlatform.isLinux (
@@ -88,7 +65,7 @@ let
   );
 
   graalvm-ce = stdenv.mkDerivation (
-    {
+    lib.recursiveUpdate {
       pname = "graalvm-ce";
 
       unpackPhase = ''
@@ -259,29 +236,22 @@ let
           ./update.sh
           "graalvm-ce"
         ];
-      }
-      // (args.passhtru or { });
-
-      meta =
+      };
 
-        (
-          {
-            homepage = "https://www.graalvm.org/";
-            description = "High-Performance Polyglot VM";
-            license = with lib.licenses; [
-              upl
-              gpl2
-              classpathException20
-              bsd3
-            ];
-            sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-            mainProgram = "java";
-            teams = [ lib.teams.graalvm-ce ];
-          }
-          // (args.meta or { })
-        );
-    }
-    // extraArgs
+      meta = {
+        homepage = "https://www.graalvm.org/";
+        description = "High-Performance Polyglot VM";
+        license = with lib.licenses; [
+          upl
+          gpl2
+          classpathException20
+          bsd3
+        ];
+        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+        mainProgram = "java";
+        teams = [ lib.teams.graalvm-ce ];
+      };
+    } extraArgs
   );
 in
 graalvm-ce
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
index b8c061f88c7d..c915abc46138 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
@@ -6,6 +6,8 @@
   makeWrapper,
   zlib,
   libxcrypt-legacy,
+}:
+{
   # extra params
   product,
   extraBuildInputs ? [ ],
@@ -15,22 +17,13 @@
 
 let
   extraArgs = removeAttrs args [
-    "lib"
-    "stdenv"
-    "autoPatchelfHook"
-    "darwin"
-    "graalvm-ce"
-    "libxcrypt-legacy"
-    "makeWrapper"
-    "zlib"
     "product"
     "extraBuildInputs"
     "extraNativeBuildInputs"
-    "meta"
   ];
 in
 stdenv.mkDerivation (
-  {
+  lib.recursiveUpdate {
     pname = product;
 
     nativeBuildInputs = [
@@ -72,23 +65,18 @@ stdenv.mkDerivation (
         ./update.sh
         product
       ];
-    }
-    // (args.passhtru or { });
+    };
 
-    meta = (
-      {
-        inherit (graalvm-ce.meta)
-          homepage
-          license
-          sourceProvenance
-          teams
-          platforms
-          ;
-        description = "High-Performance Polyglot VM (Product: ${product})";
-        mainProgram = "js";
-      }
-      // (args.meta or { })
-    );
-  }
-  // extraArgs
+    meta = {
+      inherit (graalvm-ce.meta)
+        homepage
+        license
+        sourceProvenance
+        teams
+        platforms
+        ;
+      description = "High-Performance Polyglot VM (Product: ${product})";
+      mainProgram = "js";
+    };
+  } extraArgs
 )
diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 7cc634d7995e..71e97b717bdd 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -7,9 +7,9 @@
 lib.makeScope pkgs.newScope (
   self:
   {
-    buildGraalvm = self.callPackage ./community-edition/buildGraalvm.nix;
+    buildGraalvm = self.callPackage ./community-edition/buildGraalvm.nix { };
 
-    buildGraalvmProduct = self.callPackage ./community-edition/buildGraalvmProduct.nix;
+    buildGraalvmProduct = self.callPackage ./community-edition/buildGraalvmProduct.nix { };
 
     graalvm-ce = self.callPackage ./community-edition/graalvm-ce { };
 
