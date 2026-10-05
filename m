From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] openshot-qt: provide SVG plugins for export presets
Date: Mon, 05 Oct 2026 11:51:49 +0000
Message-ID: <570485.patch.55ee1f793ebe@nixpkgs.nixlore.dev>
In-Reply-To: <570485@nixpkgs.nixlore.dev>
References: <570485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570485/commits/55ee1f793ebea1fb3946132db4f97408ff086a41
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass Qt wrapper arguments to the Python launcher so the SVG icons used to filter export targets can load.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/op/openshot-qt/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openshot-qt/package.nix b/pkgs/by-name/op/openshot-qt/package.nix
index 9459f2552fb9..89d627001947 100644
--- a/pkgs/by-name/op/openshot-qt/package.nix
+++ b/pkgs/by-name/op/openshot-qt/package.nix
@@ -6,6 +6,7 @@
   libopenshot,
   wrapGAppsHook3,
   python3Packages,
+  qt6,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -24,10 +25,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [
     doxygen
     wrapGAppsHook3
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
     gtk3
+    qt6.qtbase
+    qt6.qtsvg
   ];
 
   propagatedBuildInputs = with python3Packages; [
@@ -44,9 +48,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dontWrapGApps = true;
   dontWrapQtApps = true;
 
-  # Qt's GTK file dialog needs GTK's GSettings schemas.
+  # Pass GTK schemas and Qt plugins to the Python application wrapper.
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
   # https://github.com/OpenShot/openshot-qt/blob/930ff919762570eaf35a879574da8f8da9f196be/src/launch.py#L86
