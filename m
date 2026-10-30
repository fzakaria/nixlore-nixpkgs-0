From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] qt6Packages.qtdeclarative: Fix missing files on cross
Date: Fri, 30 Oct 2026 15:32:53 +0000
Message-ID: <581017.patch.d51a7692f214@nixpkgs.nixlore.dev>
In-Reply-To: <581017@nixpkgs.nixlore.dev>
References: <581017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581017/commits/d51a7692f214d2f8e6423c05d494c8173b036b5d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds dirs&files such as `./include/QtQuick`,`./lib/qt-6/qml/QtQuick/Controls`,`./include/QtQuickControls2`,`./include/QtLabsAnimation`

```
-- Could NOT find Qt6ShaderToolsTools (missing: Qt6ShaderToolsTools_DIR)
```

after fixing the Qt6ShaderTools -> Qt6ShaderToolsTools

```
-- Searching for tool 'Qt6::svgtoqml' in package Qt6QuickTools.
-- Could NOT find Qt6QuickTools (missing: Qt6QuickTools_DIR)
CMake Error at /nix/store/hrnc5szd8khv0r38c9bxwz16z69g24k3-qtbase-aarch64-unknown-linux-gnu-6.11.0/lib/cmake/Qt6/QtToolHelpers.cmake:1025 (message):
  Failed to find the host tool "Qt6::svgtoqml".  It is part of the
  Qt6QuickTools package, but the package could not be found.  Make sure you
  have built and installed the host Quick module, which will ensure the
  creation of the Qt6QuickTools package.
````

Which is fixed by the new line
---
 .../libraries/qt-6/modules/qtdeclarative/default.nix           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 786229c5651b..454488349a80 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -46,13 +46,14 @@ qtModule {
   ];
 
   cmakeFlags = [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
     # for some reason doesn't get found automatically on Darwin
     "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
   ]
   # Conditional is required to prevent infinite recursion during a cross build
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
   ];
 
   meta.maintainers = with lib.maintainers; [
