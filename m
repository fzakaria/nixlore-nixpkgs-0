From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/30] qtquicktimeline: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:09 +0000
Message-ID: <478115.patch.6c17f83bf852@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/6c17f83bf852faa3adbb1f07ec5599c95e117735
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add host qtdeclarative for QML tooling during cross builds
---
 .../libraries/qt-6/modules/qtquicktimeline.nix      | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
index 59c774b9abb5..49014bf89fa5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
@@ -2,6 +2,9 @@
   qtModule,
   qtbase,
   qtdeclarative,
+  lib,
+  pkgsBuildBuild,
+  stdenv,
 }:
 
 qtModule {
@@ -10,4 +13,14 @@ qtModule {
     qtbase
     qtdeclarative
   ];
+
+  # QtQuick component discovery expects Qt6Quick to be findable, and Qt6Quick depends on
+  # the build-machine Qt6QuickTools package in cross builds.
+  cmakeFlags = [
+    "-DQt6Quick_DIR=${qtdeclarative}/lib/cmake/Qt6Quick"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
 }
