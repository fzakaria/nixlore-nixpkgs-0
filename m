From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hdf5: add official ros3Support nix argument
Date: Sun, 08 Nov 2026 16:42:29 +0000
Message-ID: <584996.patch.5bf46ae09605@nixpkgs.nixlore.dev>
In-Reply-To: <584996@nixpkgs.nixlore.dev>
References: <584996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584996/commits/5bf46ae09605db6bbeb739d4a191ba0019ccb93b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5/package.nix       | 28 +++++++++++++++++++++++++-
 pkgs/development/r-modules/default.nix | 10 +++------
 2 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index a19b79407828..cb9b6c897c36 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -21,6 +21,17 @@
   jdk,
   apiVersion ? null,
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
   python3,
 }:
 
@@ -80,7 +91,21 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional fortranSupport gfortran;
 
   buildInputs =
-    optional fortranSupport gfortran ++ optional szipSupport libaec ++ optional javaSupport jdk;
+    optional fortranSupport gfortran
+    ++ optional szipSupport libaec
+    ++ optional javaSupport jdk
+    ++ optionals ros3Support [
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
 
   propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
 
@@ -96,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
     (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe))
     (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" true)
+    (lib.cmakeBool "HDF5_ENABLE_ROS3_VFD" ros3Support)
   ]
   ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion);
 
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 10c85df3c1ab..26fa6383116e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2387,13 +2387,9 @@ let
 
     Rhdf5lib =
       let
-        hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
-          cmakeFlags = (attrs.cmakeFlags or [ ]) ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
-          buildInputs = (attrs.buildInputs or [ ]) ++ [ pkgs.curl ];
-          postInstall = (attrs.postInstall or "") + ''
-            cp src/libhdf5.settings $dev/lib
-          '';
-        });
+        hdf5 = pkgs.hdf5.override {
+          ros3Support = true;
+        };
       in
       old.Rhdf5lib.overrideAttrs (attrs: {
         propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ [
