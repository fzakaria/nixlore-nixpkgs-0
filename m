From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] palp: add allDimensions option
Date: Thu, 26 Nov 2026 14:41:49 +0000
Message-ID: <593665.patch.28e1174bc499@nixpkgs.nixlore.dev>
In-Reply-To: <593665@nixpkgs.nixlore.dev>
References: <593665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593665/commits/28e1174bc4990d2d02895ed3077a3675d9dfbabf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d96a108d3116c2097734d757056e459059cd7515)
---
 pkgs/by-name/pa/palp/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/palp/package.nix b/pkgs/by-name/pa/palp/package.nix
index 6b51f029aace..bb79a366f7d9 100644
--- a/pkgs/by-name/pa/palp/package.nix
+++ b/pkgs/by-name/pa/palp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   dimensions ? 6, # works for <= dimensions dimensions, but is only optimized for that exact value
+  allDimensions ? false,
   doSymlink ? true, # symlink the executables to the default location (without dimension postfix)
 }:
 
@@ -31,11 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  preBuild = ''
+  preBuild = lib.optionalString (!allDimensions) ''
     echo Building PALP optimized for ${dim} dimensions
     sed -i "s/^#define[^a-zA-Z]*POLY_Dmax.*/#define POLY_Dmax ${dim}/" Global.h
   '';
 
+  buildFlags = lib.optionals allDimensions [
+    "all-dims"
+  ];
+
   # palp has no tests of its own. This test is an adapted sage test that failed
   # when #28029 was merged.
   doCheck = true;
@@ -50,11 +55,17 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  preInstall = lib.optionalString (!allDimensions) ''
+    for file in poly class cws nef mori; do
+      mv $file.x $file-${dim}d.x
+    done
+  '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
     for file in poly class cws nef mori; do
-      cp -p $file.x "$out/bin/$file-${dim}d.x"
+      cp -p $file-*.x $out/bin
     done
     runHook postInstall
   '';
