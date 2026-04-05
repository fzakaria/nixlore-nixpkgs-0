From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] use cmakeBool
Date: Sun, 05 Apr 2026 00:29:24 +0000
Message-ID: <506802.patch.b077ccd7891c@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/b077ccd7891c692a63044fd10fd7d17454f192b0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index f9ea08c12f18..f6121991bf9d 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -89,20 +89,18 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = lib.optional zlibSupport zlib ++ lib.optional mpiSupport mpi;
 
   cmakeFlags = [
-    "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
-    "-DBUILD_STATIC_LIBS=${lib.boolToString enableStatic}"
-    "-DDEFAULT_API_VERSION=${apiVersion}"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "-DHDF5_BUILD_WITH_INSTALL_NAME=ON"
-  ++ lib.optional cppSupport "-DHDF5_BUILD_CPP_LIB=ON"
-  ++ lib.optional fortranSupport "-DHDF5_ENABLE_FORTRAN=ON"
-  ++ lib.optional szipSupport "-DHDF5_ENABLE_SZIP_SUPPORT=ON"
-  ++ lib.optional zlibSupport "-DHDF5_ENABLE_ZLIB_SUPPORT=ON"
-  ++ lib.optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]
-  ++ lib.optional enableShared "-DBUILD_SHARED_LIBS=ON"
-  ++ lib.optional javaSupport "-DHDF5_BUILD_JAVA=ON"
-  ++ lib.optionals threadsafe [
-    "-DHDF5_ENABLE_THREADSAFE:BOOL=ON"
+    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
+    (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
+    (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
+    (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
+    (lib.cmakeBool "HDF5_ENABLE_FORTRAN" fortranSupport)
+    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
+    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" zlibSupport)
+    (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
+    (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
+    (lib.cmakeFeature "DEFAULT_API_VERSION" apiVersion)
+    (lib.cmakeFeature "HDF5_INSTALL_CMAKE_DIR" "${placeholder "dev"}/lib/cmake")
   ];
 
   postInstall = ''
