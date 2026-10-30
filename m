From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] qt6Packages.qtquick3d: Fix cross
Date: Fri, 30 Oct 2026 15:32:55 +0000
Message-ID: <581017.patch.796459e030e2@nixpkgs.nixlore.dev>
In-Reply-To: <581017@nixpkgs.nixlore.dev>
References: <581017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581017/commits/796459e030e268661dd4c7980ab99f68cce6f8c5
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Skipping the build as the condition "TARGET Qt::Quick" is not met.
Running phase: buildPhase
build flags: -j23
ninja: no work to do.
Running phase: installPhase
install flags: -j23 install
ninja: error: unknown target 'install'
```

```
Could not find a package configuration file provided by
"Qt6ShaderToolsTools" (requested version 6.11.0) with any of the following
```

```
-- Searching for tool 'Qt6::balsam' in package Qt6Quick3DTools.
-- Could NOT find Qt6Quick3DTools (missing: Qt6Quick3DTools_DIR)
```
---
 pkgs/development/libraries/qt-6/modules/qtquick3d.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index 40b95dfb9588..b87722015841 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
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
   ];
   buildInputs = [ openssl ];
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
+    "-DQt6Quick3DTools_DIR=${pkgsBuildBuild.qt6.qtquick3d}/lib/cmake/Qt6Quick3DTools"
+  ];
 }
