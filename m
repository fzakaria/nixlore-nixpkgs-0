From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] qtvirtualkeyboard: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:14 +0000
Message-ID: <478115.patch.cbe0ed9fcae4@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/cbe0ed9fcae448af27aeceefa6f79a01f7c14cfa
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add host qtdeclarative for QML tooling during cross builds
---
 .../libraries/qt-6/modules/qtvirtualkeyboard.nix    | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
index fe333c4ab623..5e274034d08a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
@@ -6,6 +6,9 @@
   hunspell,
   pkg-config,
   fetchpatch,
+  lib,
+  pkgsBuildBuild,
+  stdenv,
 }:
 
 qtModule {
@@ -25,4 +28,14 @@ qtModule {
       hash = "sha256-Uk6EJOlkCRLUg1w3ljHaxV/dXEVWyUpP/ijoyjptbNc=";
     })
   ];
+
+  # Cross: QtVirtualKeyboard is a QtQuick module; ensure Qt::Quick is discoverable
+  # and that host-side Qml/Quick tools are available.
+  cmakeFlags = [
+    "-DQt6Quick_DIR=${qtdeclarative}/lib/cmake/Qt6Quick"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
 }
