From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] everforest-gtk-theme: stop shipping the GTK2 theme
Date: Wed, 30 Sep 2026 03:20:37 +0000
Message-ID: <568480.patch.8825028fe4bc@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480/commits/8825028fe4bc6e550a4316b0bb810e6e88e7797f
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../ev/everforest-gtk-theme/package.nix       | 18 +++++++++-----
 .../ev/everforest-gtk-theme/remove-gtk2.patch | 24 +++++++++++++++++++
 2 files changed, 36 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ev/everforest-gtk-theme/remove-gtk2.patch

diff --git a/pkgs/by-name/ev/everforest-gtk-theme/package.nix b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
index 6873efcb1b45..62b4062e4b16 100644
--- a/pkgs/by-name/ev/everforest-gtk-theme/package.nix
+++ b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gnome-themes-extra,
   gtk3,
+  nix-update-script,
   sassc,
 }:
 
@@ -25,10 +25,10 @@ stdenvNoCC.mkDerivation {
     # remove when merged
     # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/35
     ./gtk3-remove-border-spacing.patch
-  ];
-
-  buildInputs = [
-    gnome-themes-extra
+    # The GTK2 themes need an engine that is no longer packaged.
+    # Replace with --no-gtk2 once merged:
+    # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/36
+    ./remove-gtk2.patch
   ];
 
   nativeBuildInputs = [
@@ -36,6 +36,10 @@ stdenvNoCC.mkDerivation {
     sassc
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontConfigure = true;
   dontBuild = true;
   dontFixup = true;
   dontDropIconThemeCache = true;
@@ -62,11 +66,13 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Everforest colour palette for GTK";
     homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ poz ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ev/everforest-gtk-theme/remove-gtk2.patch b/pkgs/by-name/ev/everforest-gtk-theme/remove-gtk2.patch
new file mode 100644
index 000000000000..3ebec8706397
--- /dev/null
+++ b/pkgs/by-name/ev/everforest-gtk-theme/remove-gtk2.patch
@@ -0,0 +1,24 @@
+--- a/themes/install.sh
++++ b/themes/install.sh
+@@ -132,13 +132,6 @@
+ 	ln -s assets/no-notifications.svg no-notifications.svg
+ 	cd - > /dev/null
+ 
+-	# GTK2 Themes
+-	mkdir -p                                                                      		 "${THEME_DIR}/gtk-2.0"
+-	# cp -r "${SRC_DIR}/main/gtk-2.0/gtkrc${theme}${ELSE_DARK:-}${ctype}" 				 "${THEME_DIR}/gtk-2.0/gtkrc"
+-	cp -r "${SRC_DIR}/main/gtk-2.0/common/"*'.rc'                                 		 "${THEME_DIR}/gtk-2.0"
+-	cp -r "${SRC_DIR}/assets/gtk-2.0/assets-common${ELSE_DARK:-}"                 		 "${THEME_DIR}/gtk-2.0/assets"
+-	cp -r "${SRC_DIR}/assets/gtk-2.0/assets${theme}${ELSE_DARK:-}${ctype}/"*"png" 		 "${THEME_DIR}/gtk-2.0/assets"
+-
+ 	# GTK3 Themes
+ 	mkdir -p                                                                             "${THEME_DIR}/gtk-3.0"
+     cp -r "${SRC_DIR}/assets/gtk/assets${theme}${ctype}"                                 "${THEME_DIR}/gtk-3.0/assets"
+@@ -576,7 +569,6 @@
+ 		for color in "${colors[@]}"; do
+ 			for size in "${sizes[@]}"; do
+ 				install "${dest:-$DEST_DIR}" "${name:-$THEME_NAME}" "$theme" "$color" "$size" "$ctype" "$window"
+-				make_gtkrc "${dest:-$DEST_DIR}" "${name:-$THEME_NAME}" "$theme" "$color" "$size" "$ctype" "$window"
+ 			done
+ 		done
+ 	done
