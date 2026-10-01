From: "Mike Purvis" <mike.purvis@simberobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtabmap: split dev output
Date: Thu, 01 Oct 2026 12:23:43 +0000
Message-ID: <569009.patch.918596c8d394@nixpkgs.nixlore.dev>
In-Reply-To: <569009@nixpkgs.nixlore.dev>
References: <569009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569009/commits/918596c8d3944c0f2d2c1635a743e64cc88c8371
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/rt/rtabmap/package.nix | 32 ++++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index cc1bb30d60bf..53c7095e9208 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "rtabmap";
   version = "0.23.8";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -53,13 +58,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bVy/C6ZQdY7LmMW3vxxM5PCEtY/hBqrNsIdGcEulagU=";
   };
 
-  # Fix boost 1.89 compatibility
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail \
-        "find_package(Boost COMPONENTS thread filesystem system program_options date_time chrono timer serialization REQUIRED)" \
-        "find_package(Boost COMPONENTS thread filesystem program_options date_time chrono timer serialization REQUIRED)"
-  '';
+  postPatch =
+    # Fix boost 1.89 compatibility
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          "find_package(Boost COMPONENTS thread filesystem system program_options date_time chrono timer serialization REQUIRED)" \
+          "find_package(Boost COMPONENTS thread filesystem program_options date_time chrono timer serialization REQUIRED)"
+    ''
+    # Install headers under CMAKE_INSTALL_INCLUDEDIR so they land in dev, and
+    # the exported targets point there rather than at a stale $out/include.
+    + ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          "set(INSTALL_INCLUDE_DIR include/" \
+          "set(INSTALL_INCLUDE_DIR \''${CMAKE_INSTALL_INCLUDEDIR}/"
+    '';
 
   nativeBuildInputs = [
     cmake
@@ -103,6 +117,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INCLUDE_PATH" "${lib.getDev pcl'}/include/pcl-${lib.versions.majorMinor pcl'.version}")
   ];
 
+  postInstall = ''
+    moveToOutput "lib/*/*.cmake" "''${!outputDev}"
+  '';
+
   passthru = {
     updateScript = gitUpdater { };
   };
