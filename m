From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highfive: 2.10.1 -> 3.3.0
Date: Sun, 22 Feb 2026 12:56:53 +0000
Message-ID: <493021.patch.40dc5785dfe0@nixpkgs.nixlore.dev>
In-Reply-To: <493021@nixpkgs.nixlore.dev>
References: <493021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493021/commits/40dc5785dfe09f7584acd405c6168d8a4a2dc07f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/highfive-devs/highfive/blob/v3.3.0/CHANGELOG.md
Diff: https://github.com/highfive-devs/highfive/compare/v2.10.1...v3.3.0
---
 pkgs/by-name/hi/highfive/package.nix | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/hi/highfive/package.nix b/pkgs/by-name/hi/highfive/package.nix
index 202d6239c11a..2e38ca138c1b 100644
--- a/pkgs/by-name/hi/highfive/package.nix
+++ b/pkgs/by-name/hi/highfive/package.nix
@@ -3,8 +3,6 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  boost,
-  eigen,
   hdf5,
   mpiSupport ? hdf5.mpiSupport,
   mpi ? hdf5.mpi,
@@ -14,20 +12,18 @@ assert mpiSupport -> mpi != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highfive${lib.optionalString mpiSupport "-mpi"}";
-  version = "2.10.1";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
-    owner = "BlueBrain";
-    repo = "HighFive";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Nv+nbel/xGlGTB8sKF0EM1xwz/ZEri5uGB7ma6Ba6fo=";
+    owner = "highfive-devs";
+    repo = "highfive";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-BuDvoQgMdZIDHYwXqigM78DQ+WtT+K0FdXERMUjmXc0=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    boost
-    eigen
     hdf5
   ];
 
@@ -36,19 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cmakeFlags = [
-    "-DHIGHFIVE_USE_BOOST=ON"
-    "-DHIGHFIVE_USE_EIGEN=ON"
     "-DHIGHFIVE_EXAMPLES=OFF"
     "-DHIGHFIVE_UNIT_TESTS=OFF"
-    "-DHIGHFIVE_USE_INSTALL_DEPS=ON"
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ]
-  ++ (lib.optionals mpiSupport [ "-DHIGHFIVE_PARALLEL_HDF5=ON" ]);
+  ++ (lib.optionals mpiSupport [ "-DHDF5_IS_PARALLEL=ON" ]);
 
   meta = {
     description = "Header-only C++ HDF5 interface";
+    homepage = "https://github.com/highfive-devs/highfive";
+    changelog = "https://github.com/highfive-devs/highfive/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.boost;
-    homepage = "https://bluebrain.github.io/HighFive/";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ robertodr ];
   };
