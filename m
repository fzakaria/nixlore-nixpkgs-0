From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] qt6Packages.qtwebchannel: Fix missing files on cross
Date: Fri, 30 Oct 2026 15:32:58 +0000
Message-ID: <581017.patch.1e3892309cfb@nixpkgs.nixlore.dev>
In-Reply-To: <581017@nixpkgs.nixlore.dev>
References: <581017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581017/commits/1e3892309cfb1cb316f66822a3d069c5db9270ce
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./include/QtWebChannelQuick
./lib/cmake/Qt6Qml
./lib/cmake/Qt6WebChannelQuick
./lib/qt-6/qml/QtWebChannel
```
---
 pkgs/development/libraries/qt-6/modules/qtwebchannel.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix b/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
index b60e802312e3..25544343332b 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
@@ -1,4 +1,7 @@
 {
+  lib,
+  stdenv,
+  pkgsBuildBuild,
   qtModule,
   qtbase,
   qtdeclarative,
@@ -14,4 +17,7 @@ qtModule {
     qtwebsockets
   ];
   buildInputs = [ openssl ];
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
 }
