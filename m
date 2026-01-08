From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] qtquick3dphysics: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:16 +0000
Message-ID: <478115.patch.1cd369764b89@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/1cd369764b89bc7046150de751ec4f87b3bc17d8
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add host qtdeclarative/qtquick3d for tooling during cross builds
---
 .../qt-6/modules/qtquick3dphysics.nix         | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
index b49c286f9df0..4a484e27405a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
@@ -4,6 +4,9 @@
   stdenv,
   qtbase,
   qtquick3d,
+  qtshadertools,
+  pkgsBuildBuild,
+  qtdeclarative,
 }:
 
 qtModule {
@@ -11,6 +14,25 @@ qtModule {
   propagatedBuildInputs = [
     qtbase
     qtquick3d
+    qtshadertools
   ];
+
+  postPatch = ''
+    # Windows includes are case-insensitive; cross builds on Linux are not.
+    # PhysX uses <Winsock2.h> but MinGW headers provide <winsock2.h>.
+    substituteInPlace src/3rdparty/PhysX/source/foundation/src/windows/PsWindowsSocket.cpp \
+      --replace-fail '<Winsock2.h>' '<winsock2.h>'
+  '';
+
+  cmakeFlags = [
+    "-DQt6Quick3D_DIR=${qtquick3d.dev}/lib/cmake/Qt6Quick3D"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+    "-DQt6Quick3DTools_DIR=${pkgsBuildBuild.qt6.qtquick3d}/lib/cmake/Qt6Quick3DTools"
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
+  ];
+
   meta.mainProgram = "cooker";
 }
