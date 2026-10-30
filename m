From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] qt6Packages.qtquicktimeline: Fix cross
Date: Fri, 30 Oct 2026 15:32:54 +0000
Message-ID: <581017.patch.e7c9e9654346@nixpkgs.nixlore.dev>
In-Reply-To: <581017@nixpkgs.nixlore.dev>
References: <581017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581017/commits/e7c9e96543463061271747c131b93be8625a3a71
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
---
 pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
index 59c774b9abb5..17443d4171e5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
@@ -1,4 +1,7 @@
 {
+  lib,
+  stdenv,
+  pkgsBuildBuild,
   qtModule,
   qtbase,
   qtdeclarative,
@@ -10,4 +13,7 @@ qtModule {
     qtbase
     qtdeclarative
   ];
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
 }
