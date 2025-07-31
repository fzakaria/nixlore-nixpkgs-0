From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ecl: set lisp attrs from passthru
Date: Thu, 31 Jul 2025 16:56:13 +0000
Message-ID: <429897.patch.802ed2a4985f@nixpkgs.nixlore.dev>
In-Reply-To: <429897@nixpkgs.nixlore.dev>
References: <429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429897/commits/802ed2a4985f133c7bdf54d69ec859dfb2c3888b
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ecl/default.nix | 25 ++++++++++++++++++----
 pkgs/top-level/all-packages.nix            | 10 ++-------
 2 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index c937ad95afa4..be719b37e1d0 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -17,17 +17,20 @@
   threadSupport ? true,
   useBoehmgc ? false,
   boehmgc,
+  # lisp-modules related args
+  wrapLisp,
+  packageOverrides ? (self: super: { }),
 }:
 
 let
   cc = if stdenv.cc.isClang then clang else gcc;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ecl";
   version = "24.5.10";
 
   src = fetchurl {
-    url = "https://common-lisp.net/project/ecl/static/files/release/ecl-${version}.tgz";
+    url = "https://common-lisp.net/project/ecl/static/files/release/ecl-${finalAttrs.version}.tgz";
     hash = "sha256-5Opluxhh4OSVOGv6i8ZzvQFOltPPnZHpA4+RQ1y+Yis=";
   };
 
@@ -88,6 +91,20 @@ stdenv.mkDerivation rec {
     }"
   '';
 
+  passthru = {
+    inherit
+      (wrapLisp {
+        inherit packageOverrides;
+        pkg = finalAttrs.finalPackage;
+        faslExt = "fas";
+      })
+      pkgs
+      withPackages
+      buildASDFSystem
+      withOverrides
+      ;
+  };
+
   meta = with lib; {
     description = "Lisp implementation aiming to be small, fast and easy to embed";
     homepage = "https://common-lisp.net/project/ecl/";
@@ -95,6 +112,6 @@ stdenv.mkDerivation rec {
     mainProgram = "ecl";
     teams = [ lib.teams.lisp ];
     platforms = platforms.unix;
-    changelog = "https://gitlab.com/embeddable-common-lisp/ecl/-/raw/${version}/CHANGELOG";
+    changelog = "https://gitlab.com/embeddable-common-lisp/ecl/-/raw/${finalAttrs.version}/CHANGELOG";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12e788916731..adb68b7c79a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9876,14 +9876,8 @@ with pkgs;
   };
 
   # Embeddable Common Lisp
-  ecl = wrapLisp {
-    pkg = callPackage ../development/compilers/ecl { };
-    faslExt = "fas";
-  };
-  ecl_16_1_2 = wrapLisp {
-    pkg = callPackage ../development/compilers/ecl/16.1.2.nix { };
-    faslExt = "fas";
-  };
+  ecl = callPackage ../development/compilers/ecl { };
+  ecl_16_1_2 = callPackage ../development/compilers/ecl/16.1.2.nix { };
 
   # GNU Common Lisp
   gcl = wrapLisp {
