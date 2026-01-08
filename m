From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] qtdeclarative: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:03 +0000
Message-ID: <478115.patch.a0f5da4f6510@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/a0f5da4f651097ab182aeb42218f6cd46dc33770
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add buildPackages.qtdeclarative to nativeBuildInputs when cross-compiling
- Provides QML tools (qmllint, qmlimportscanner, ...)
---
 .../libraries/qt-6/modules/qtdeclarative/default.nix       | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 07f95c229028..a54dbd828869 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -58,13 +58,18 @@ qtModule {
   ];
 
   cmakeFlags = [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
+    # QtQuick (and related modules) are only built if the build-machine `qsb` tool is found
+    # (see qtdeclarative's `src/CMakeLists.txt` gating on `TARGET Qt::qsb`).
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
     # for some reason doesn't get found automatically on Darwin
     "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
   ]
   # Conditional is required to prevent infinite recursion during a cross build
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    # Required for cross builds: qtdeclarative builds host tools (e.g. `svgtoqml`) via
+    # `qt_internal_find_tool()` which locates them in the host-side Qt6QuickTools package.
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
   ];
 
   meta.maintainers = with lib.maintainers; [
