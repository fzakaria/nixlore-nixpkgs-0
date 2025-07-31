From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] abcl: set lisp attrs from passthru
Date: Thu, 31 Jul 2025 16:56:12 +0000
Message-ID: <429897.patch.8e00c2e41cb9@nixpkgs.nixlore.dev>
In-Reply-To: <429897@nixpkgs.nixlore.dev>
References: <429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429897/commits/8e00c2e41cb94eba6955145ee81ecbdfa84996ec
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/abcl/default.nix | 18 +++++++++++++++++-
 pkgs/top-level/all-packages.nix             | 11 ++++-------
 2 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
index 4d1d5daf58b4..8b65fded83dd 100644
--- a/pkgs/development/compilers/abcl/default.nix
+++ b/pkgs/development/compilers/abcl/default.nix
@@ -7,6 +7,9 @@
   jdk,
   makeWrapper,
   stripJavaArchivesHook,
+  # lisp-modules related args
+  wrapLisp,
+  packageOverrides ? (self: super: { }),
 }:
 
 let
@@ -54,7 +57,20 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    inherit
+      (wrapLisp {
+        inherit packageOverrides;
+        pkg = finalAttrs.finalPackage;
+        faslExt = "abcl";
+      })
+      pkgs
+      withPackages
+      buildASDFSystem
+      withOverrides
+      ;
+  };
 
   meta = {
     description = "JVM-based Common Lisp implementation";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5f6ca7bd24b..12e788916731 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9836,13 +9836,10 @@ with pkgs;
   wrapLisp = callPackage ../development/lisp-modules/nix-cl.nix { };
 
   # Armed Bear Common Lisp
-  abcl = wrapLisp {
-    pkg = callPackage ../development/compilers/abcl {
-      # https://armedbear.common-lisp.dev/ lists OpenJDK 17 as the highest
-      # supported JDK.
-      jdk = openjdk17;
-    };
-    faslExt = "abcl";
+  abcl = callPackage ../development/compilers/abcl {
+    # https://armedbear.common-lisp.dev/ lists OpenJDK 17 as the highest
+    # supported JDK.
+    jdk = openjdk17;
   };
 
   # Clozure Common Lisp
