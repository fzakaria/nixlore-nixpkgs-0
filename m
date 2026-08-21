From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: fix gdal minimal cross compilation
Date: Fri, 21 Aug 2026 00:47:20 +0000
Message-ID: <554878.patch.58af126efab1@nixpkgs.nixlore.dev>
In-Reply-To: <554878@nixpkgs.nixlore.dev>
References: <554878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554878/commits/58af126efab184c8cc625895a6ab183f74c05a24
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdal/package.nix | 8 +++++++-
 pkgs/by-name/gd/gdal/tests.nix   | 3 +++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index d51f642dd9f3..3311cf902063 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -80,6 +80,7 @@
   zlib,
   zstd,
   buildPackages,
+  pkgsCross,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdal" + lib.optionalString useMinimalFeatures "-minimal";
@@ -98,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     doxygen
     graphviz
     pkg-config
+    (buildPackages.python3.withPackages (ps: [ ps.numpy ]))
     python3Packages.setuptools
     python3Packages.wrapPython
     swig
@@ -324,9 +326,13 @@ stdenv.mkDerivation (finalAttrs: {
     popd # autotest
   '';
 
-  passthru.tests = callPackage ./tests.nix { gdal = finalAttrs.finalPackage; };
+  passthru.tests = callPackage ./tests.nix {
+    gdal = finalAttrs.finalPackage;
+    inherit pkgsCross;
+  };
 
   __darwinAllowLocalNetworking = true;
+  strictDeps = true;
 
   meta = {
     changelog = "https://github.com/OSGeo/gdal/blob/${finalAttrs.src.tag}/NEWS.md";
diff --git a/pkgs/by-name/gd/gdal/tests.nix b/pkgs/by-name/gd/gdal/tests.nix
index 7b648fefa9e9..a48e08006665 100644
--- a/pkgs/by-name/gd/gdal/tests.nix
+++ b/pkgs/by-name/gd/gdal/tests.nix
@@ -4,6 +4,7 @@
   jdk,
   lib,
   testers,
+  pkgsCross,
 }:
 
 let
@@ -66,4 +67,6 @@ in
     ${lib.getExe jdk} -Djava.library.path=${gdal}/lib/ -cp ${gdal}/share/java/gdal-${version}.jar main.java
     touch $out
   '';
+
+  aarch64-multiplatform-minimal = pkgsCross.aarch64-multiplatform.gdalMinimal;
 }
