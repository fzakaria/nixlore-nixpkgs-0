From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] qt6.qttools: fix cross build
Date: Sun, 09 Aug 2026 12:12:41 +0000
Message-ID: <550761.patch.48c1ee8ba0a8@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/48c1ee8ba0a8b96722bf76b0f8c63c9e5c6b33fb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qttools/default.nix  | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index 79134fcef3b3..00671d8a85ce 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -38,9 +38,22 @@ qtModule {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
 
   cmakeFlags =
+    let
+      qttoolsBuildBuild = pkgsBuildBuild.qt6.qttools.override {
+        inherit withClang;
+      };
+    in
+    # Conditional is required to prevent infinite recursion during a cross build
+    # If we want to build withClang in cross, we need tools that are only built when clang is enabled for the native build
     lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
-      "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
+      "-DQt6LinguistTools_DIR=${qttoolsBuildBuild}/lib/cmake/Qt6LinguistTools"
+      "-DQt6ToolsTools_DIR=${qttoolsBuildBuild}/lib/cmake/Qt6ToolsTools"
+    ]
+    # qttranslations builds qttools with `qtdeclarative = null` (see
+    # ../../default.nix), so there are no Quick/Qml tools to point at there
+    ++ lib.optionals (qtdeclarative != null) [
+      "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+      "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
     ]
     ++ [
       (lib.cmakeBool "FEATURE_clang" withClang)
