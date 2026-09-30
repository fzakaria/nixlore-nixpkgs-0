From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] whitesur-gtk-theme: stop shipping the GTK2 theme
Date: Wed, 30 Sep 2026 03:20:34 +0000
Message-ID: <568480.patch.71c6aaea7e6b@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480/commits/71c6aaea7e6bab08e3cbb82af3b85f390af1bcec
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../by-name/wh/whitesur-gtk-theme/package.nix | 30 +++++++++++--------
 .../wh/whitesur-gtk-theme/remove-gtk2.patch   | 16 ++++++++++
 2 files changed, 33 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/wh/whitesur-gtk-theme/remove-gtk2.patch

diff --git a/pkgs/by-name/wh/whitesur-gtk-theme/package.nix b/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
index 3c4fd03bb5ce..ee682c2f0f9a 100644
--- a/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
+++ b/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   dialog,
   glib,
-  gnome-themes-extra,
   jdupes,
   libxml2,
   sassc,
@@ -91,18 +90,21 @@ lib.checkListOfEnum "${pname}: window control buttons variants" [ "normal" "alt"
   [ "default" "smaller" "bigger" ]
   (single panelSize)
 
-  stdenv.mkDerivation
-  rec {
-    pname = "whitesur-gtk-theme";
+  stdenvNoCC.mkDerivation
+  (finalAttrs: {
+    inherit pname;
     version = "2026-08-08";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = "whitesur-gtk-theme";
-      rev = version;
+      tag = finalAttrs.version;
       hash = "sha256-L8hDF1P+4q7RqohIzYyAw3c6iQvecfQm6ga+IKG0IZ8=";
     };
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     nativeBuildInputs = [
       dialog
       glib
@@ -112,9 +114,10 @@ lib.checkListOfEnum "${pname}: window control buttons variants" [ "normal" "alt"
       util-linux
     ];
 
-    buildInputs = [
-      gnome-themes-extra # adwaita engine for Gtk2
-    ];
+    # The GTK2 themes need an engine that is no longer packaged.
+    # Replace with --no-gtk2 once merged:
+    # https://github.com/vinceliuice/WhiteSur-gtk-theme/pull/1437
+    patches = [ ./remove-gtk2.patch ];
 
     postPatch = ''
       find -name "*.sh" -print0 | while IFS= read -r -d ''' file; do
@@ -128,6 +131,7 @@ lib.checkListOfEnum "${pname}: window control buttons variants" [ "normal" "alt"
       substituteInPlace libs/lib-core.sh --replace-fail 'MY_HOME=$(getent passwd "''${MY_USERNAME}" | cut -d: -f6)' 'MY_HOME=/tmp'
     '';
 
+    dontConfigure = true;
     dontBuild = true;
 
     installPhase = ''
@@ -154,13 +158,13 @@ lib.checkListOfEnum "${pname}: window control buttons variants" [ "normal" "alt"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = {
       description = "MacOS BigSur like Gtk+ theme based on Elegant Design";
       homepage = "https://github.com/vinceliuice/WhiteSur-gtk-theme";
       license = lib.licenses.mit;
-      platforms = lib.platforms.unix;
+      platforms = lib.platforms.all;
       maintainers = with lib.maintainers; [ romildo ];
     };
-  }
+  })
diff --git a/pkgs/by-name/wh/whitesur-gtk-theme/remove-gtk2.patch b/pkgs/by-name/wh/whitesur-gtk-theme/remove-gtk2.patch
new file mode 100644
index 000000000000..fd0c8b7e67d8
--- /dev/null
+++ b/pkgs/by-name/wh/whitesur-gtk-theme/remove-gtk2.patch
@@ -0,0 +1,16 @@
+--- a/libs/lib-install.sh
++++ b/libs/lib-install.sh
+@@ -483,13 +483,6 @@
+ 
+   #----------------Misc------------------#
+ 
+-  mkdir -p                                                                                    "${TARGET_DIR}/gtk-2.0"
+-  cp -r "${THEME_SRC_DIR}/main/gtk-2.0/gtkrc${color}${theme}${scheme}"                        "${TARGET_DIR}/gtk-2.0/gtkrc"
+-  cp -r "${THEME_SRC_DIR}/main/gtk-2.0/menubar-toolbar${color}.rc"                            "${TARGET_DIR}/gtk-2.0/menubar-toolbar.rc"
+-  cp -r "${THEME_SRC_DIR}/main/gtk-2.0/common/"*".rc"                                         "${TARGET_DIR}/gtk-2.0"
+-  cp -r "${THEME_SRC_DIR}/assets/gtk-2.0/assets-common${color}${scheme}"                      "${TARGET_DIR}/gtk-2.0/assets"
+-  cp -r "${THEME_SRC_DIR}/assets/gtk-2.0/assets${color}${theme}${scheme}/"*".png"             "${TARGET_DIR}/gtk-2.0/assets"
+-
+   local HDPI_TARGET_DIR="${TARGET_DIR}-hdpi"
+   local XHDPI_TARGET_DIR="${TARGET_DIR}-xhdpi"
+ 
