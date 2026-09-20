From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuifimanager: drop qt6gtk2, prevent double wrapping
Date: Sun, 20 Sep 2026 01:40:44 +0000
Message-ID: <565104.patch.1c4068cd78da@nixpkgs.nixlore.dev>
In-Reply-To: <565104@nixpkgs.nixlore.dev>
References: <565104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565104/commits/1c4068cd78da4820d9295d636928d75c0dd3574f
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuifimanager/package.nix | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/tu/tuifimanager/package.nix b/pkgs/by-name/tu/tuifimanager/package.nix
index 4dab7e11b8a8..bda6ca5778f9 100644
--- a/pkgs/by-name/tu/tuifimanager/package.nix
+++ b/pkgs/by-name/tu/tuifimanager/package.nix
@@ -4,7 +4,6 @@
   python3Packages,
   fetchFromGitHub,
   kdePackages,
-  gnome-themes-extra,
   qt6,
   makeWrapper,
   x11Support ? stdenv.hostPlatform.isLinux,
@@ -44,6 +43,12 @@ lib.throwIf (enableDragAndDrop && !hasDndSupport)
         makeWrapper
       ]);
 
+    makeWrapperArgs = lib.optionals enableDragAndDrop [
+      "--set"
+      "tuifi_synth_dnd"
+      "True"
+    ];
+
     dependencies = [
       python3Packages.send2trash
       python3Packages.uni-curses
@@ -54,21 +59,8 @@ lib.throwIf (enableDragAndDrop && !hasDndSupport)
       python3Packages.requests
       python3Packages.python-xlib
       kdePackages.qtbase
-      kdePackages.qt6gtk2
     ]);
 
-    postFixup =
-      let
-        # fix missing 'adwaita' warning missing with ncurses tui
-        # see: https://github.com/NixOS/nixpkgs/issues/60918
-        theme = gnome-themes-extra;
-      in
-      lib.optionalString enableDragAndDrop ''
-        wrapProgram $out/bin/tuifi \
-          --prefix GTK_PATH : "${theme}/lib/gtk-2.0" \
-          --set tuifi_synth_dnd True
-      '';
-
     pythonImportsCheck = [ "TUIFIManager" ];
 
     meta = {
