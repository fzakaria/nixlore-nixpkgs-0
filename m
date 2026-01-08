From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] qtdatavis3d: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:04 +0000
Message-ID: <478115.patch.1dc291c791b4@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/1dc291c791b4946942855bbe53867971cd0dcaf6
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add host qtdeclarative/qtquick3d for QML tooling during cross builds
---
 .../libraries/qt-6/modules/qtdatavis3d.nix      | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdatavis3d.nix b/pkgs/development/libraries/qt-6/modules/qtdatavis3d.nix
index 4e3eca80a9ed..5b65fdab5766 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdatavis3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdatavis3d.nix
@@ -2,6 +2,9 @@
   qtModule,
   qtbase,
   qtdeclarative,
+  lib,
+  pkgsBuildBuild,
+  stdenv,
 }:
 
 qtModule {
@@ -10,4 +13,18 @@ qtModule {
     qtbase
     qtdeclarative
   ];
+
+  # Qt6 component discovery expects Qt6<Module> packages to be available.
+  # In our split-prefix Qt packaging this needs a bit of help, especially for
+  # cross builds where QmlTools must come from the build machine.
+  #
+  # MSYS2 reference: mingw-w64-qt6-datavis3d depends on qt6-declarative.
+  cmakeFlags = [
+    "-DQt6Quick_DIR=${qtdeclarative}/lib/cmake/Qt6Quick"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    # Qt6Quick depends on the (host) Qt6QuickTools package when cross-compiling.
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
 }
