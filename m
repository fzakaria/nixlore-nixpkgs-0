From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] palp: redo dimension build options
Date: Sat, 28 Nov 2026 21:23:29 +0000
Message-ID: <594727.patch.5fe44f6ce5e5@nixpkgs.nixlore.dev>
In-Reply-To: <594727@nixpkgs.nixlore.dev>
References: <594727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594727/commits/5fe44f6ce5e54c669eac08314b94acfb56bbff6a
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix |  8 ++------
 pkgs/by-name/pa/palp/package.nix      | 18 +++---------------
 pkgs/by-name/sa/sage/package.nix      | 25 -------------------------
 3 files changed, 5 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index 99e78c3ac8b7..dd5332e9d77a 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -67,10 +67,6 @@
 assert disableDocs -> !downloadDocs;
 let
   generateDocs = !(disableDocs || downloadDocs);
-
-  palpCustom = palp.override {
-    allDimensions = true;
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "macaulay2";
@@ -146,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     msolve
     nauty
     normaliz
-    palpCustom
+    palp
     topcom
   ]
   ++ lib.optionals generateDocs [
@@ -236,7 +232,7 @@ stdenv.mkDerivation (finalAttrs: {
           nauty
           normaliz
           openssl
-          palpCustom
+          palp
           R
           topcom
         ]
diff --git a/pkgs/by-name/pa/palp/package.nix b/pkgs/by-name/pa/palp/package.nix
index 52325208f935..485e39b7aecd 100644
--- a/pkgs/by-name/pa/palp/package.nix
+++ b/pkgs/by-name/pa/palp/package.nix
@@ -3,13 +3,12 @@
   stdenv,
   fetchurl,
   singular,
-  dimensions ? 6, # works for <= dimensions dimensions, but is only optimized for that exact value
-  allDimensions ? false,
+  defaultDimension ? 6, # the dimension for the default executables to be symlinked to
   doSymlink ? true, # symlink the executables to the default location (without dimension postfix)
 }:
 
 let
-  dim = toString dimensions;
+  dim = toString defaultDimension;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "palp";
@@ -34,12 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  preBuild = lib.optionalString (!allDimensions) ''
-    echo Building PALP optimized for ${dim} dimensions
-    sed -i "s/^#define[^a-zA-Z]*POLY_Dmax.*/#define POLY_Dmax ${dim}/" Global.h
-  '';
-
-  buildFlags = lib.optionals allDimensions [
+  buildFlags = [
     "all-dims"
   ];
 
@@ -48,12 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     singular
   ];
 
-  preInstall = lib.optionalString (!allDimensions) ''
-    for file in poly class cws nef mori; do
-      mv $file.x $file-${dim}d.x
-    done
-  '';
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
index 49ed64329c6b..ec0f900cd00c 100644
--- a/pkgs/by-name/sa/sage/package.nix
+++ b/pkgs/by-name/sa/sage/package.nix
@@ -78,7 +78,6 @@ let
     inherit
       python3
       singular
-      palp
       flint
       pythonEnv
       maxima
@@ -170,30 +169,6 @@ let
   # openblasCompat.
   flint = pkgs.flint.override { withBlas = false; };
 
-  # Multiple palp dimensions need to be available and sage expects them all to be
-  # in the same folder.
-  palp = symlinkJoin {
-    name = "palp-${pkgs.palp.version}";
-    paths = [
-      (pkgs.palp.override {
-        dimensions = 4;
-        doSymlink = false;
-      })
-      (pkgs.palp.override {
-        dimensions = 5;
-        doSymlink = false;
-      })
-      (pkgs.palp.override {
-        dimensions = 6;
-        doSymlink = true;
-      })
-      (pkgs.palp.override {
-        dimensions = 11;
-        doSymlink = false;
-      })
-    ];
-  };
-
   # Sage expects those in the same directory.
   pari_data = symlinkJoin {
     name = "pari_data";
