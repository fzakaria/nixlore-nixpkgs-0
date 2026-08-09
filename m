From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/40] qt6.qttranslations: fix cross build
Date: Sun, 09 Aug 2026 12:12:43 +0000
Message-ID: <550761.patch.7f081a635803@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/7f081a635803ea6b9b1f427765ccedd225d70249
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qt-6/modules/qttranslations.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
index db6028f25dd4..7fc20cb26bed 100644
--- a/pkgs/development/libraries/qt-6/modules/qttranslations.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
@@ -1,7 +1,10 @@
 {
   qtModule,
+  lib,
+  stdenv,
   python3,
   qttools,
+  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -15,4 +18,9 @@ qtModule {
   separateDebugInfo = false;
   outputs = [ "out" ];
   allowedReferences = [ "out" ];
+
+  # Conditional is required to prevent infinite recursion during a cross build
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
+  ];
 }
