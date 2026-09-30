From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] gnome-themes-extra: build no engines
Date: Wed, 30 Sep 2026 03:20:32 +0000
Message-ID: <568480.patch.5d2c4c037843@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480/commits/5d2c4c037843292c8c35a9e6f2367b41fab431b6
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../by-name/gn/gnome-themes-extra/package.nix | 49 ++++++++++++-------
 1 file changed, 32 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-themes-extra/package.nix b/pkgs/by-name/gn/gnome-themes-extra/package.nix
index 6215ac0d98a8..3fe1431e46a3 100644
--- a/pkgs/by-name/gn/gnome-themes-extra/package.nix
+++ b/pkgs/by-name/gn/gnome-themes-extra/package.nix
@@ -6,48 +6,54 @@
   gtk3,
   gnome,
   adwaita-icon-theme,
-  librsvg,
   pkg-config,
-  pango,
-  atk,
-  gtk2,
-  gdk-pixbuf,
   hicolor-icon-theme,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-themes-extra";
   version = "3.28";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-themes-extra/${lib.versions.majorMinor version}/gnome-themes-extra-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-themes-extra/${lib.versions.majorMinor finalAttrs.version}/gnome-themes-extra-${finalAttrs.version}.tar.xz";
     hash = "sha256-fEugv/AB8G2Jg8/BBa2qxC3x0SZ6JZF5ingLrFV6WBk=";
   };
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = finalAttrs.pname;
     };
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
     intltool
     gtk3
-  ];
-  buildInputs = [
-    gtk3
-    librsvg
-    pango
-    atk
-    gtk2
-    gdk-pixbuf
+    hicolor-icon-theme # its setup hook symlinks inherited parent icon themes
   ];
   propagatedBuildInputs = [
     adwaita-icon-theme
     hicolor-icon-theme
   ];
 
+  postPatch = ''
+    # The catalogues are installed and then deleted again, leaving empty directories.
+    substituteInPlace Makefile.in \
+      --replace-fail 'SUBDIRS = themes po' 'SUBDIRS = themes'
+
+    # HighContrast is the one theme whose GTK2 part is not gated on the engine.
+    substituteInPlace themes/HighContrast/Makefile.in \
+      --replace-fail 'SUBDIRS = gtk-3.0 gtk-2.0 icons' 'SUBDIRS = gtk-3.0 icons'
+  '';
+
+  configureFlags = [
+    "--disable-gtk2-engine"
+    "--disable-gtk3-engine"
+  ];
+
   dontDropIconThemeCache = true;
 
   postInstall = ''
@@ -55,7 +61,16 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    description = "Dark Adwaita variant, GTK theme index files and the HighContrast icon theme";
+    longDescription = ''
+      What is left of the old GNOME 3 theme module now that GTK3 carries the
+      Adwaita and HighContrast stylesheets itself: `Adwaita-dark`, so the dark
+      variant can be picked by name; the `index.theme` entries appearance dialogs
+      need to discover these themes on disk; and the HighContrast icons.
+    '';
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-themes-extra";
+    license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
     teams = [ lib.teams.gnome ];
   };
-}
+})
