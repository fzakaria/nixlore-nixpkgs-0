From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] add pkg config test; fix cmake install dir again
Date: Sun, 05 Apr 2026 00:29:37 +0000
Message-ID: <506802.patch.537d2cb530ca@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/537d2cb530ca01689ddd3445ecbb3142edb4c047
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 82e71860c796..427089f41be2 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
     (lib.cmakeBool "HDF5_ALLOW_UNSUPPORTED" allowUnsupported)
     (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion)
-    (lib.cmakeFeature "HDF5_INSTALL_CMAKE_DIR" "${placeholder "out"}/lib/cmake/hdf5")
+    (lib.cmakeFeature "HDF5_INSTALL_CMAKE_DIR" "lib/cmake/hdf5")
   ];
 
   postInstall = ''
@@ -95,9 +95,17 @@ stdenv.mkDerivation (finalAttrs: {
       mpi
       ;
 
-    tests.cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "hdf5" ];
-      package = finalAttrs.finalPackage;
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        moduleNames = [ "hdf5" ];
+        versionCheck = true;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "hdf5" ];
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
     };
   };
 
