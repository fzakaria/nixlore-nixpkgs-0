From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] qtwebview: support MinGW cross
Date: Thu, 08 Jan 2026 16:07:15 +0000
Message-ID: <478115.patch.3e1a0b5ce6a7@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/3e1a0b5ce6a7f445387fe5bd3c1eb3961a029609
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Avoid qtwebengine on Windows (unsupported)
- Add host qtdeclarative for QML tooling during cross builds
---
 .../libraries/qt-6/modules/qtwebview.nix          | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebview.nix b/pkgs/development/libraries/qt-6/modules/qtwebview.nix
index 87ea9b8287a1..81c41f6038cf 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebview.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebview.nix
@@ -4,6 +4,7 @@
   qtModule,
   qtdeclarative,
   qtwebengine,
+  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -11,5 +12,17 @@ qtModule {
   propagatedBuildInputs = [
     qtdeclarative
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ qtwebengine ];
+  # qtwebengine isn't available on MinGW hostPlatform in nixpkgs. MSYS2's qt6-webview
+  # also doesn't depend on qt6-webengine. Keep WebEngine only where it is supported.
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform qtwebengine) [ qtwebengine ];
+
+  # Cross: webview contains a QtQuick QML module (uses qt_internal_add_qml_module).
+  # Ensure Qt6Qml/Qt6Quick are "FOUND" by providing the build-machine tool packages.
+  cmakeFlags = [
+    "-DQt6Quick_DIR=${qtdeclarative}/lib/cmake/Qt6Quick"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
+  ];
 }
