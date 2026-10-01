From: "Mike Purvis" <mike.purvis@simberobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcl: split dev output
Date: Thu, 01 Oct 2026 03:26:17 +0000
Message-ID: <568869.patch.fbc0670fbf66@nixpkgs.nixlore.dev>
In-Reply-To: <568869@nixpkgs.nixlore.dev>
References: <568869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568869/commits/fbc0670fbf667ffceced9e69506ad2215bcf4034
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pc/pcl/package.nix     | 17 +++++++++++++++++
 pkgs/by-name/rt/rtabmap/package.nix |  2 +-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index 2b326ed73ff7..bcfbf2fd0ed0 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+KyaajJM0I5CAcr8AiOLC4TkGV3Gm73a0/X8LQWFZMI=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   patches = [
     (fetchpatch {
       # see https://github.com/NixOS/nixpkgs/issues/485826 to be removed at next release after 1.15.1
@@ -86,6 +91,18 @@ stdenv.mkDerivation (finalAttrs: {
     vtk
   ];
 
+  postInstall = ''
+    moveToOutput "share/pcl-*" "$dev"
+  '';
+
+  # PCLConfig.cmake is in dev and needs an absolute path back to the libraries
+  postFixup = ''
+    substituteInPlace "$dev"/share/pcl-*/PCLConfig.cmake \
+      --replace-fail \
+        'set(PCL_LIBRARY_DIRS "''${PCL_ROOT}/lib")' \
+        "set(PCL_LIBRARY_DIRS \"$out/lib\")"
+  '';
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_CUDA" cudaSupport)
     (lib.cmakeBool "BUILD_GPU" cudaSupport)
diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index b8dc6c2f8c95..cc1bb30d60bf 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-Wno-c++20-extensions";
 
   cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_INCLUDE_PATH" "${pcl'}/include/pcl-${lib.versions.majorMinor pcl'.version}")
+    (lib.cmakeFeature "CMAKE_INCLUDE_PATH" "${lib.getDev pcl'}/include/pcl-${lib.versions.majorMinor pcl'.version}")
   ];
 
   passthru = {
