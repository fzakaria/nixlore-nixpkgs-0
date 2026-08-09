From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/40] qt6.qt3d: fix cross build
Date: Sun, 09 Aug 2026 12:12:11 +0000
Message-ID: <550761.patch.537dadb52bc3@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/537dadb52bc308828866fb5ce5ff5e49e7b9179b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qt3d.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qt3d.nix b/pkgs/development/libraries/qt-6/modules/qt3d.nix
index 8963b75a5811..9d4c8dd09d7e 100644
--- a/pkgs/development/libraries/qt-6/modules/qt3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qt3d.nix
@@ -5,6 +5,7 @@
   qtdeclarative,
   qtmultimedia,
   assimp,
+  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -27,5 +28,8 @@ qtModule {
   cmakeFlags = [
     (lib.cmakeBool "FEATURE_qt3d_system_assimp" true) # use nix assimp
     (lib.cmakeBool "TEST_assimp" true) # required for internal cmake asserts
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
   ];
 }
