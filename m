From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hdf5: remove BUILD_WITH_INSTALL_NAME cmake flag
Date: Tue, 14 Apr 2026 07:02:44 +0000
Message-ID: <509836.patch.cc3efd541144@nixpkgs.nixlore.dev>
In-Reply-To: <509836@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836/commits/cc3efd541144f02154faa74d4f2dc0b272a85ed6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argument is ignored by cmake according to the build log.
---
 pkgs/tools/misc/hdf5/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 7c31123922f1..03b37ba350ee 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation rec {
     "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
     (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
     (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
-    (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
     (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
     (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
     (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
