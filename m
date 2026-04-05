From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] check threadsafe
Date: Sun, 05 Apr 2026 00:29:32 +0000
Message-ID: <506802.patch.2172d7d3902d@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/2172d7d3902d9a9dc83077e159a19d754bf8887a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 88af4ad0143b..0dca5ef41490 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -22,6 +22,7 @@
 }:
 
 assert (cppSupport && mpiSupport) -> allowUnsupported;
+assert (threadsafe && (cppSupport || mpiSupport || fortranSupport)) -> allowUnsupported;
 
 # See https://github.com/HDFGroup/hdf5/blob/develop/CMakeLists.txt
 # for valid versions
@@ -70,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
     (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
     (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
+    (lib.cmakeBool "HDF5_BUILD_HL_LIB" !threadsafe)
     (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
     (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" true)
     (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
