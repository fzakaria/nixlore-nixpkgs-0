From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] qtlocation: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:10 +0000
Message-ID: <478115.patch.1fc32ccd97ce@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/1fc32ccd97cef723831f2adc61594a54e8c3ec98
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add host qtdeclarative/qtpositioning for tooling during cross builds
---
 .../libraries/qt-6/modules/qtlocation.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtlocation.nix b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
index 120b05b0b193..bbf0f6825b29 100644
--- a/pkgs/development/libraries/qt-6/modules/qtlocation.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
@@ -3,6 +3,9 @@
   qtbase,
   qtdeclarative,
   qtpositioning,
+  lib,
+  pkgsBuildBuild,
+  stdenv,
 }:
 
 qtModule {
@@ -12,4 +15,15 @@ qtModule {
     qtdeclarative
     qtpositioning
   ];
+
+  # Qt6Qml (from qtdeclarative) requires the build-machine Qt6QmlTools package in cross builds.
+  # qtlocation disables itself when Qt::Qml isn't available, which leaves no `install` target.
+  cmakeFlags = [
+    "-DQt6Quick_DIR=${qtdeclarative}/lib/cmake/Qt6Quick"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
+
 }
