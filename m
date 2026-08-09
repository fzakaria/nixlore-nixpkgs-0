From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] qt6.qtquick3d: fix cross build
Date: Sun, 09 Aug 2026 12:12:27 +0000
Message-ID: <550761.patch.35b254bcf01f@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/35b254bcf01f36308f53da95412a49e4a7814c4d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qt-6/modules/qtquick3d.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index 40b95dfb9588..1f98f3ffd349 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -1,8 +1,11 @@
 {
   qtModule,
+  stdenv,
+  lib,
   qtbase,
   qtdeclarative,
   openssl,
+  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -12,4 +15,13 @@ qtModule {
     qtdeclarative
   ];
   buildInputs = [ openssl ];
+
+  cmakeFlags = [
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
+  ]
+  # Conditional is required to prevent infinite recursion during a cross build
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6Quick3DTools_DIR=${pkgsBuildBuild.qt6.qtquick3d}/lib/cmake/Qt6Quick3DTools"
+  ];
 }
