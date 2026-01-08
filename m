From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] qtquickeffectmaker: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:17 +0000
Message-ID: <478115.patch.9078fafdc57e@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/9078fafdc57ec6a6b681639d3049787fc2e58937
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add host qtdeclarative/qtquickeffectmaker/qtshadertools for tooling during cross builds
- Provide QT_HOST_PATH for effect compilation
---
 .../qt-6/modules/qtquickeffectmaker.nix       | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
index f71c891e5f8f..13e92cbdeae2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
@@ -1,14 +1,46 @@
 {
   qtModule,
+  lib,
+  pkgsBuildBuild,
+  stdenv,
   qtbase,
+  qtdeclarative,
   qtquick3d,
+  qtshadertools,
 }:
 
 qtModule {
   pname = "qtquickeffectmaker";
   propagatedBuildInputs = [
     qtbase
+    qtdeclarative
     qtquick3d
+    qtshadertools
   ];
+
+  postPatch =
+    # For the MinGW cross use-case we do not need to execute target binaries during the build
+    lib.optionalString
+      (!stdenv.buildPlatform.canExecute stdenv.hostPlatform && stdenv.hostPlatform.isMinGW)
+      ''
+        substituteInPlace CMakeLists.txt \
+          --replace-fail 'if(CMAKE_CROSSCOMPILING)' 'if(FALSE)'
+      ''
+    # Windows headers are case-insensitive; cross builds on Linux are not.
+    # MinGW provides <windows.h>, but upstream includes <Windows.h>.
+    + lib.optionalString stdenv.hostPlatform.isMinGW ''
+      substituteInPlace tools/qqem/main.cpp \
+        --replace-fail '<Windows.h>' '<windows.h>'
+    '';
+
+  cmakeFlags = [
+    "-DQt6Quick_DIR=${qtdeclarative}/lib/cmake/Qt6Quick"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
+  ];
+
   meta.mainProgram = "qqem";
 }
