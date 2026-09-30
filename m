From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] orchis-theme: stop shipping the GTK2 theme
Date: Wed, 30 Sep 2026 03:20:35 +0000
Message-ID: <568480.patch.353f428c2b7c@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480/commits/353f428c2b7c742559d5f60b4aa19b893cad933c
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/or/orchis-theme/package.nix      | 26 ++++++++++++-------
 .../by-name/or/orchis-theme/remove-gtk2.patch | 20 ++++++++++++++
 2 files changed, 37 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/or/orchis-theme/remove-gtk2.patch

diff --git a/pkgs/by-name/or/orchis-theme/package.nix b/pkgs/by-name/or/orchis-theme/package.nix
index b4f323cac5b7..8a2d596ba6b4 100644
--- a/pkgs/by-name/or/orchis-theme/package.nix
+++ b/pkgs/by-name/or/orchis-theme/package.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   gtk3,
-  gnome-themes-extra,
+  nix-update-script,
   sassc,
   border-radius ? null, # Suggested: 2 < value < 16
   tweaks ? [ ], # can be "solid" "compact" "black" "primary" "macos" "submenu" "nord|dracula"
@@ -35,30 +35,36 @@ assert nordXorDracula;
 lib.checkListOfEnum "${pname}: theme tweaks" validTweaks tweaks
 
   stdenvNoCC.mkDerivation
-  rec {
+  (finalAttrs: {
     inherit pname;
     version = "2026-07-07";
 
     src = fetchFromGitHub {
       repo = "Orchis-theme";
       owner = "vinceliuice";
-      rev = version;
+      tag = finalAttrs.version;
       hash = "sha256-oX6+tPe0nGsl+OzFZCpbKvE00Z/xvP+NoHY7QZ9YAo0=";
     };
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     nativeBuildInputs = [
       gtk3
       sassc
     ];
 
-    buildInputs = [ gnome-themes-extra ];
+    # The GTK2 themes need an engine that is no longer packaged.
+    # Replace with --no-gtk2 once merged:
+    # https://github.com/vinceliuice/Orchis-theme/pull/603
+    patches = [ ./remove-gtk2.patch ];
 
-    preInstall = ''
-      mkdir -p $out/share/themes
-    '';
+    dontConfigure = true;
+    dontBuild = true;
 
     installPhase = ''
       runHook preInstall
+
       bash install.sh -d $out/share/themes -t all \
         ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
         ${lib.optionalString (border-radius != null) ("--round " + toString border-radius + "px")}
@@ -69,11 +75,13 @@ lib.checkListOfEnum "${pname}: theme tweaks" validTweaks tweaks
       runHook postInstall
     '';
 
+    passthru.updateScript = nix-update-script { };
+
     meta = {
       description = "Material Design theme for GNOME/GTK based desktop environments";
       homepage = "https://github.com/vinceliuice/Orchis-theme";
       license = lib.licenses.gpl3Plus;
-      platforms = lib.platforms.linux;
+      platforms = lib.platforms.all;
       maintainers = [ lib.maintainers.ncfavier ];
     };
-  }
+  })
diff --git a/pkgs/by-name/or/orchis-theme/remove-gtk2.patch b/pkgs/by-name/or/orchis-theme/remove-gtk2.patch
new file mode 100644
index 000000000000..f7714031dacb
--- /dev/null
+++ b/pkgs/by-name/or/orchis-theme/remove-gtk2.patch
@@ -0,0 +1,20 @@
+--- a/core.sh
++++ b/core.sh
+@@ -104,17 +104,6 @@
+   ln -s assets/process-working.svg process-working.svg
+   ln -s assets/no-notifications.svg no-notifications.svg
+ 
+-  mkdir -p                                                                                   "$THEME_DIR/gtk-2.0"
+-  cp -r "$SRC_DIR/gtk-2.0/common/"{apps.rc,hacks.rc,main.rc}                                 "$THEME_DIR/gtk-2.0"
+-  cp -r "$SRC_DIR/gtk-2.0/assets-folder/assets-common${ELSE_DARK:-}$ctype"                   "$THEME_DIR/gtk-2.0/assets"
+-  cp -r "$SRC_DIR/gtk-2.0/assets-folder/assets$theme${ELSE_DARK:-}$ctype/"*"png"             "$THEME_DIR/gtk-2.0/assets"
+-
+-  make_gtkrc
+-
+-  if [[ "$primary" != "true" ]]; then
+-    cp -rf "$SRC_DIR/gtk-2.0/assets-folder/assets-default-radio${ELSE_DARK:-}$ctype"/*.png   "$THEME_DIR/gtk-2.0/assets"
+-  fi
+-
+   mkdir -p                                                                                   "$THEME_DIR/gtk-3.0"
+   cp -r "$SRC_DIR/gtk/assets$theme$ctype"                                                    "$THEME_DIR/gtk-3.0/assets"
+   cp -r "$SRC_DIR/gtk/scalable"                                                              "$THEME_DIR/gtk-3.0/assets"
