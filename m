From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] qt6Packages.qtlocation: Fix cross
Date: Fri, 30 Oct 2026 15:32:56 +0000
Message-ID: <581017.patch.fc74942f57fa@nixpkgs.nixlore.dev>
In-Reply-To: <581017@nixpkgs.nixlore.dev>
References: <581017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581017/commits/fc74942f57fa77d1c7effbc44f52c52fab0e61ae
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Could NOT find Qt6QmlTools (missing: Qt6QmlTools_DIR)
Could NOT find Qt6QuickTools (missing: Qt6QuickTools_DIR)
Could NOT find Qt6QmlTools (missing: Qt6QmlTools_DIR)
Could NOT find Qt6PositioningQuick (missing: Qt6PositioningQuick_DIR)
Could NOT find Qt6QmlTools (missing: Qt6QmlTools_DIR)
```
---
 pkgs/development/libraries/qt-6/modules/qtlocation.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtlocation.nix b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
index 120b05b0b193..133c3bb453a0 100644
--- a/pkgs/development/libraries/qt-6/modules/qtlocation.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
@@ -1,4 +1,7 @@
 {
+  lib,
+  stdenv,
+  pkgsBuildBuild,
   qtModule,
   qtbase,
   qtdeclarative,
@@ -12,4 +15,9 @@ qtModule {
     qtdeclarative
     qtpositioning
   ];
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
+  ];
 }
