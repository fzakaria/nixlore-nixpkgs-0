From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5_2: gate szip support with an hdf5 like argument flag
Date: Sat, 07 Nov 2026 21:01:31 +0000
Message-ID: <584688.patch.466ac63780a4@nixpkgs.nixlore.dev>
In-Reply-To: <584688@nixpkgs.nixlore.dev>
References: <584688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584688/commits/466ac63780a4567acac6ef0ffd433692725da1f5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 206bb4e6887e..ac5b3b892bb8 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -13,6 +13,7 @@
   zlib,
   testers,
   ctestCheckHook,
+  szipSupport ? true,
   cppSupport ? true,
   fortranSupport ? false,
   mpiSupport ? false,
@@ -103,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
       };
     };
     inherit
+      szipSupport
       cppSupport
       fortranSupport
       mpiSupport
@@ -134,8 +136,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Need to propagate cmake deps
   propagatedBuildInputs = [
     zlib
-    libaec
   ]
+  ++ lib.optional szipSupport libaec
   ++ lib.optional mpiSupport mpi;
 
   cmakeFlags = [
@@ -146,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_STATIC_EXECS" enableStatic)
     (lib.cmakeBool "HDF5_ONLY_SHARED_LIBS" enableShared)
     (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
-    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" true)
+    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
     (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
     (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
     (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
