From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/30] qtlottie: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:07 +0000
Message-ID: <478115.patch.40e1a4b75a68@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/40e1a4b75a684ef50937be3f1838a4edceb81290
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add host qtdeclarative for QML tooling during cross builds
---
 .../libraries/qt-6/modules/qtlottie.nix       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtlottie.nix b/pkgs/development/libraries/qt-6/modules/qtlottie.nix
index c1cefda1984c..cd4602b6a7a7 100644
--- a/pkgs/development/libraries/qt-6/modules/qtlottie.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtlottie.nix
@@ -2,6 +2,10 @@
   qtModule,
   qtbase,
   qtdeclarative,
+  qtsvg,
+  lib,
+  pkgsBuildBuild,
+  stdenv,
 }:
 
 qtModule {
@@ -9,5 +13,20 @@ qtModule {
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
+    qtsvg
+  ];
+
+  # qtlottie uses qt_internal_add_qml_module(), which is available only when the
+  # Qt Qml component is successfully found. In cross builds, Qt6Qml depends on
+  # build-machine QmlTools and Qt6Quick depends on build-machine QuickTools.
+  cmakeFlags = [
+    "-DQt6Quick_DIR=${qtdeclarative}/lib/cmake/Qt6Quick"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+    # qtlottie builds the host tool `lottietoqml` via qt_internal_find_tool(), which
+    # locates it in the host-side Qt6LottieTools package.
+    "-DQt6LottieTools_DIR=${pkgsBuildBuild.qt6.qtlottie}/lib/cmake/Qt6LottieTools"
   ];
 }
