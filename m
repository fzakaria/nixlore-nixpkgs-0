From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qttools: add desktop files for GUI tools
Date: Thu, 11 Sep 2025 08:48:46 +0000
Message-ID: <441994.patch.8503c157ebfb@nixpkgs.nixlore.dev>
In-Reply-To: <441994@nixpkgs.nixlore.dev>
References: <441994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441994/commits/8503c157ebfbcc66970209adcdeb13e20e90e9d1
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qttools/default.nix        | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index fd68b6fd087e..16728c2d9d3f 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -7,6 +7,7 @@
   qtdeclarative,
   cups,
   llvmPackages,
+  fetchpatch,
   # clang-based c++ parser for qdoc and lupdate
   withClang ? false,
 }:
@@ -22,12 +23,20 @@ qtModule {
     qtdeclarative
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+  cmakeFlags = [
+    "-DQT_INSTALL_XDG_DESKTOP_ENTRIES=ON"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
     "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
   ];
   patches = [
     ./paths.patch
+    (fetchpatch {
+      name = "add-desktop-files.patch";
+      url = "https://code.qt.io/cgit/qt/qttools.git/patch/?id=9cbd235f7e9dd5baea2f55a6fe1c29a7abd7255b";
+      hash = "sha256-Plu9Wx7pPxTa0jkNG96gBYb1T0L9VQC5xBoHsVj/NC4=";
+    })
   ];
   env.NIX_CFLAGS_COMPILE = toString [
     "-DNIX_OUTPUT_OUT=\"${placeholder "out"}\""
