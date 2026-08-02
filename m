From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] adapta-gtk-theme: remove gtk-2
Date: Sun, 02 Aug 2026 22:00:22 +0000
Message-ID: <548594.patch.465cac803a88@nixpkgs.nixlore.dev>
In-Reply-To: <548594@nixpkgs.nixlore.dev>
References: <548594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548594/commits/465cac803a88e6a0d5477fe2d0808a8834159fd8
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ad/adapta-gtk-theme/disable-gtk2.patch    | 89 +++++++++++++++++++
 pkgs/by-name/ad/adapta-gtk-theme/package.nix  |  7 +-
 2 files changed, 93 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ad/adapta-gtk-theme/disable-gtk2.patch

diff --git a/pkgs/by-name/ad/adapta-gtk-theme/disable-gtk2.patch b/pkgs/by-name/ad/adapta-gtk-theme/disable-gtk2.patch
new file mode 100644
index 000000000000..0a5df8c07991
--- /dev/null
+++ b/pkgs/by-name/ad/adapta-gtk-theme/disable-gtk2.patch
@@ -0,0 +1,89 @@
+diff --git a/configure.ac b/configure.ac
+index e59085f6..908a38bc 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -24,6 +24,7 @@ AC_PREFIX_DEFAULT(/usr/local)
+ AM_SILENT_RULES([yes])
+ 
+ ADAPTA_OPTION([PARALLEL],     [parallel],     [parallel-build],      [disable])
++ADAPTA_OPTION([GTK_2],        [gtk_2],        [Gtk-2.0],             [disable])
+ ADAPTA_OPTION([GTK_NEXT],     [gtk_next],     [Gtk-4.0],             [disable])
+ ADAPTA_OPTION([GNOME],        [gnome],        [Gnome-Shell],         [enable])
+ ADAPTA_OPTION([CINNAMON],     [cinnamon],     [Cinnamon],            [enable])
+@@ -106,7 +107,7 @@ AC_MSG_RESULT([
+         | Supported Gtk+ Version
+         -----------------------------------------------------------------
+ 
+-         Gtk+ 2.0:               always
++         Gtk+ 2.0:               $ENABLE_GTK_2 (default: no)
+          Gtk+ 3.20:              always
+          Gtk+ 3.22:              always
+          Gtk+ 3.24:              always
+diff --git a/gtk/Makefile.am b/gtk/Makefile.am
+index d3291a40..349d18ed 100644
+--- a/gtk/Makefile.am
++++ b/gtk/Makefile.am
+@@ -528,7 +528,10 @@ all:
+ 	$(MKDIR_P) $(srcdir)/asset/assets-gtk2/Toolbar && \
+ 	$(MKDIR_P) $(srcdir)/asset/assets-gtk3
+ 
++if ENABLE_GTK_2
+ 	cd $(srcdir)/gtk-2.0 && ./recolor-gtk2.sh
++endif
++
+ if ENABLE_PARALLEL
+ 	cd $(srcdir)/sass && $(PARALLEL) $(parallel_option) ::: \
+ 		"$(SASSC) $(sassc_option) 3.20/gtk.scss ../gtk-3.20/gtk-contained.css" \
+@@ -593,12 +596,11 @@ if ENABLE_XFCE
+ endif
+ 
+ if ENABLE_PARALLEL
++if ENABLE_GTK_2
+ 	cd $(srcdir)/asset/assets-gtk2-scripts && \
+ 		./recolor-assets-gtk2.sh
+ 	cd $(srcdir)/asset/assets-gtk2-scripts && \
+ 		./clone-assets-gtk2.sh
+-	cd $(srcdir)/asset/assets-gtk3-scripts && \
+-		./recolor-assets-gtk3.sh
+ 	cd $(srcdir)/asset/assets-gtk2-scripts && \
+ 	$(PARALLEL) $(parallel_option) ./render-assets-gtk2.sh ::: \
+ 		arrow \
+@@ -611,6 +613,9 @@ if ENABLE_PARALLEL
+ 		range \
+ 		scrollbar \
+ 		spin
++endif
++	cd $(srcdir)/asset/assets-gtk3-scripts && \
++		./recolor-assets-gtk3.sh
+ 	cd $(srcdir)/asset/assets-gtk3-scripts && \
+ 	$(PARALLEL) $(parallel_option) ./render-assets-gtk3.sh ::: \
+ 		checkbox \
+@@ -623,10 +628,12 @@ if ENABLE_PARALLEL
+ 		window-maximize \
+ 		window-unmaximize
+ else
++if ENABLE_GTK_2
+ 	cd $(srcdir)/asset/assets-gtk2-scripts && \
+ 		./recolor-assets-gtk2.sh && \
+ 		./clone-assets-gtk2.sh && \
+ 		./render-assets-gtk2.sh all
++endif
+ 	cd $(srcdir)/asset/assets-gtk3-scripts && \
+ 		./recolor-assets-gtk3.sh && \
+ 		./render-assets-gtk3.sh all
+@@ -686,6 +693,7 @@ install-data-local:
+ 	$(MKDIR_P) $(noktoetadir)/gtk-3.24
+ 	cp -Rv $(gtk324noktoeta_file) $(noktoetadir)/gtk-3.24
+ 
++if ENABLE_GTK_2
+ 	$(MKDIR_P) $(adaptadir)/gtk-2.0
+ 	$(MKDIR_P) $(adaptadir)/gtk-2.0/Arrows
+ 	$(MKDIR_P) $(adaptadir)/gtk-2.0/Buttons
+@@ -813,6 +821,7 @@ install-data-local:
+ 	cp -Rv $(gtk2_nokto_shadow_file) $(noktoetadir)/gtk-2.0/Shadows
+ 	cp -Rv $(gtk2_nokto_spin_file) $(noktoetadir)/gtk-2.0/Spin
+ 	cp -Rv $(gtk2_nokto_toolbar_file) $(noktoetadir)/gtk-2.0/Toolbar
++endif
+ 
+ if ENABLE_GTK_NEXT
+ 	$(MKDIR_P) $(adaptadir)/gtk-4.0
diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index 670cff3ad815..844e2174a5e0 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -11,7 +11,6 @@
   glib,
   gdk-pixbuf,
   librsvg,
-  gtk-engine-murrine,
   gnome-shell,
 }:
 
@@ -26,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "19skrhp10xx07hbd0lr3d619vj2im35d8p9rmb4v4zacci804q04";
   };
 
+  patches = [
+    ./disable-gtk2.patch
+  ];
+
   preferLocalBuild = true;
 
   nativeBuildInputs = [
@@ -44,8 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
   ];
 
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
   postPatch = "patchShebangs .";
 
   configureFlags = [
