From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] qt6Packages.qtpositioning: Fix missing files on cross
Date: Fri, 30 Oct 2026 15:32:57 +0000
Message-ID: <581017.patch.fff865657bae@nixpkgs.nixlore.dev>
In-Reply-To: <581017@nixpkgs.nixlore.dev>
References: <581017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581017/commits/fff865657bae21303e66d4c1ef78a39c6402951c
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./include/QtPositioningQuick
./lib/cmake/Qt6PositioningQuick
./lib/cmake/Qt6PositioningQuickPrivate
./lib/qt-6/qml/QtPositioning
```
+ more
---
 pkgs/development/libraries/qt-6/modules/qtpositioning.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
index f0f8a3f525be..655ea3fa2f1e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
@@ -1,4 +1,7 @@
 {
+  lib,
+  stdenv,
+  pkgsBuildBuild,
   qtModule,
   qtbase,
   qtdeclarative,
@@ -16,4 +19,7 @@ qtModule {
   ];
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
 }
