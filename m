From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] qt6Packages.qtspeech: Fix missing files on cross
Date: Fri, 30 Oct 2026 15:32:59 +0000
Message-ID: <581017.patch.ccfe4eaa9267@nixpkgs.nixlore.dev>
In-Reply-To: <581017@nixpkgs.nixlore.dev>
References: <581017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581017/commits/ccfe4eaa926793bc607066eaa774a484fa5513ac
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./lib/cmake/Qt6Qml/QmlPlugins
./lib/qt-6/qml/QtTextToSpeech
```
---
 pkgs/development/libraries/qt-6/modules/qtspeech.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtspeech.nix b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
index 4867bcaf7ee9..fb2e2db47b93 100644
--- a/pkgs/development/libraries/qt-6/modules/qtspeech.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
@@ -2,6 +2,7 @@
   qtModule,
   lib,
   stdenv,
+  pkgsBuildBuild,
   qtbase,
   qtmultimedia,
   pkg-config,
@@ -22,4 +23,7 @@ qtModule {
     qtbase
     qtmultimedia
   ];
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+  ];
 }
