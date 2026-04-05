From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] default api version v200
Date: Sun, 05 Apr 2026 00:29:20 +0000
Message-ID: <506802.patch.0d5b281d5491@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/0d5b281d549170b266d9bb4a1e72f189f2a6d8c4
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 46e3e55269ca..15fb52a9c693 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -19,7 +19,7 @@
   javaSupport ? false,
   jdk,
   threadsafe ? false,
-  apiVersion ? null,
+  apiVersion ? "v200",
 }:
 
 # cpp and mpi options are mutually exclusive
@@ -35,7 +35,6 @@ assert lib.elem apiVersion [
   "v112"
   "v114"
   "v200"
-  null
 ];
 
 stdenv.mkDerivation (finalAttrs: {
@@ -92,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
     "-DBUILD_STATIC_LIBS=${lib.boolToString enableStatic}"
+    "-DDEFAULT_API_VERSION=${apiVersion}"
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin "-DHDF5_BUILD_WITH_INSTALL_NAME=ON"
   ++ lib.optional cppSupport "-DHDF5_BUILD_CPP_LIB=ON"
@@ -101,7 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]
   ++ lib.optional enableShared "-DBUILD_SHARED_LIBS=ON"
   ++ lib.optional javaSupport "-DHDF5_BUILD_JAVA=ON"
-  ++ lib.optional (apiVersion != null) "-DDEFAULT_API_VERSION=${apiVersion}"
   ++ lib.optionals threadsafe [
     "-DHDF5_ENABLE_THREADSAFE:BOOL=ON"
     "-DHDF5_BUILD_HL_LIB=OFF"
