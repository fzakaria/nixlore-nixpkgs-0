From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opcua-client-gui: 0.8.4 -> 1.0.2
Date: Tue, 10 Nov 2026 14:49:30 +0000
Message-ID: <586159.patch.279e04256ebe@nixpkgs.nixlore.dev>
In-Reply-To: <586159@nixpkgs.nixlore.dev>
References: <586159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586159/commits/279e04256ebeceeba05c2e729138cb922d43b76e
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FreeOpcUa/opcua-client-gui/releases/tag/1.0.2

Upstream moved from PyQt5 to PyQt6 and vendored opcua-widgets as
the uawidgets module, so switch to qt6 and drop the opcua-widgets
dependency. Also migrate to pyproject = true.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/opcua-client-gui/package.nix | 28 +++++++++++---------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/opcua-client-gui/package.nix b/pkgs/by-name/op/opcua-client-gui/package.nix
index feca957884af..14c47dead63d 100644
--- a/pkgs/by-name/op/opcua-client-gui/package.nix
+++ b/pkgs/by-name/op/opcua-client-gui/package.nix
@@ -6,28 +6,30 @@
   makeDesktopItem,
   copyDesktopItems,
   desktopToDarwinBundle,
-  qt5,
+  qt6,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "opcua-client-gui";
-  version = "0.8.4";
-  format = "setuptools";
+  version = "1.0.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FreeOpcUa";
     repo = "opcua-client-gui";
     tag = finalAttrs.version;
-    hash = "sha256-0BH1Txr3z4a7iFcsfnovmBUreXMvIX2zpZa8QivQVx8=";
+    hash = "sha256-4GjKfcWktbPV6JAO7My95GiYVXGl6QnwVomkwKXuHGo=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   buildInputs = [
-    qt5.qtwayland
+    qt6.qtwayland
   ];
 
   nativeBuildInputs = [
     copyDesktopItems
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
@@ -35,23 +37,25 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
-  propagatedBuildInputs = with python3Packages; [
-    pyqt5
+  dependencies = with python3Packages; [
+    pyqt6
     asyncua
-    opcua-widgets
     numpy
     pyqtgraph
   ];
 
+  pythonImportsCheck = [
+    "uaclient"
+    "uawidgets"
+  ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "opcua-client";
       exec = "opcua-client";
       comment = "OPC UA Client";
-      type = "Application";
-      #no icon because the app dosn't have one
+      # No icon because the app doesn't have one.
       desktopName = "opcua-client";
-      terminal = false;
       categories = [ "Utility" ];
     })
   ];
