From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: select native Qt tools when cross compiling
Date: Tue, 08 Sep 2026 08:42:13 +0000
Message-ID: <561198.patch.b4415a7fb412@nixpkgs.nixlore.dev>
In-Reply-To: <561198@nixpkgs.nixlore.dev>
References: <561198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561198/commits/b4415a7fb41211b1eb290f0f3ff6cc7be8eb764f
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacity/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 272a4e1a89f9..c437a06535d5 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  buildPackages,
 
   # nativeBuildInputs
   cmake,
@@ -71,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     python3
-    qt6.qttools
+    (lib.getBin qt6.qttools)
     qt6.wrapQtAppsHook
     wxwidgets
   ]
@@ -124,6 +125,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" stdenv.hostPlatform.darwinMinVersion)
     # Nix performs stripping after deployment.
     (lib.cmakeFeature "AU4_MACDEPLOYQT_EXTRA_OPTIONS" "-no-strip")
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    (lib.cmakeFeature "QT_HOST_PATH" "${buildPackages.qt6.qtbase}")
+    (lib.cmakeFeature "Qt6QmlTools_DIR" "${buildPackages.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools")
+    (lib.cmakeFeature "Qt6QuickTools_DIR" "${buildPackages.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools")
+    (lib.cmakeFeature "Qt6ShaderToolsTools_DIR" "${buildPackages.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools")
   ];
 
   preConfigure = ''
