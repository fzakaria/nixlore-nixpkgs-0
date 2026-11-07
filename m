From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] hdf5: add support for ROS3 backend support
Date: Sat, 07 Nov 2026 00:43:51 +0000
Message-ID: <584219.patch.27c3089cec17@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/27c3089cec177632a3ca592627604dc7c6cdb5ee
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5/package.nix       | 27 +++++++++++++++++++++++++-
 pkgs/development/r-modules/default.nix |  8 +-------
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 206bb4e6887e..2268ef095d8a 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -18,6 +18,17 @@
   mpiSupport ? false,
   javaSupport ? false,
   threadsafe ? false,
+  ros3Support ? false,
+  curl,
+  aws-c-s3,
+  aws-c-auth,
+  aws-c-common,
+  aws-c-cal,
+  aws-c-io,
+  aws-c-http,
+  aws-c-compression,
+  aws-checksums,
+  s2n-tls,
   apiVersion ? null,
 }:
 
@@ -129,7 +140,20 @@ stdenv.mkDerivation (finalAttrs: {
     mpiCheckPhaseHook
   ];
 
-  buildInputs = lib.optional javaSupport jdk;
+  buildInputs =
+    lib.optional javaSupport jdk
+    ++ lib.optionals ros3Support [
+      curl
+      aws-c-s3
+      aws-c-auth
+      aws-c-common
+      aws-c-cal
+      aws-c-io
+      aws-c-http
+      aws-c-compression
+      aws-checksums
+      s2n-tls
+    ];
 
   # Need to propagate cmake deps
   propagatedBuildInputs = [
@@ -155,6 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
     (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
     (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe)) # high-level API and threadsafe is unsupported
+    (lib.cmakeBool "HDF5_ENABLE_ROS3_VFD" ros3Support)
 
     # broken in nixpkgs since around 1.14.3 -> 1.14.4.3
     # https://github.com/HDFGroup/hdf5/issues/4208#issuecomment-2098698567
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 10c85df3c1ab..251077457828 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2387,13 +2387,7 @@ let
 
     Rhdf5lib =
       let
-        hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
-          cmakeFlags = (attrs.cmakeFlags or [ ]) ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
-          buildInputs = (attrs.buildInputs or [ ]) ++ [ pkgs.curl ];
-          postInstall = (attrs.postInstall or "") + ''
-            cp src/libhdf5.settings $dev/lib
-          '';
-        });
+        hdf5 = pkgs.hdf5.override { ros3Support = true; };
       in
       old.Rhdf5lib.overrideAttrs (attrs: {
         propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ [
