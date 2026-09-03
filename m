From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gexiv2: rename to gexiv2_0_10
Date: Thu, 03 Sep 2026 22:34:46 +0000
Message-ID: <559679.patch.297611bdffe8@nixpkgs.nixlore.dev>
In-Reply-To: <559679@nixpkgs.nixlore.dev>
References: <559679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559679/commits/297611bdffe8a3c143f93aa5b279534bb8591eb5
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the older ABI version as the default seems odd and the different
gexiv2 packages appear to be fundamentally incompatible, so drop the
unsuffixed version similar to webkitgtk and as discussed in [1].

[1] https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5199018730
---
 .../graphics/gimp/2.0/default.nix             |  4 +-
 pkgs/applications/graphics/gimp/default.nix   |  6 +-
 .../graphics/gimp/plugins/default.nix         |  2 +-
 pkgs/by-name/en/entangle/package.nix          |  4 +-
 pkgs/by-name/ge/gegl/package.nix              |  4 +-
 pkgs/by-name/ge/gexiv2/package.nix            | 93 ------------------
 pkgs/by-name/ge/gexiv2_0_10/package.nix       | 94 +++++++++++++++++++
 pkgs/by-name/gr/gramps/package.nix            |  4 +-
 .../ra/rapid-photo-downloader/package.nix     |  4 +-
 pkgs/by-name/tu/tuba/package.nix              |  4 +-
 pkgs/by-name/va/variety/package.nix           |  4 +-
 pkgs/by-name/vi/viking/package.nix            |  4 +-
 .../pantheon-shell/default.nix                |  4 +-
 .../elementary-settings-daemon/default.nix    |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 15 files changed, 119 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/ge/gexiv2/package.nix
 create mode 100644 pkgs/by-name/ge/gexiv2_0_10/package.nix

diff --git a/pkgs/applications/graphics/gimp/2.0/default.nix b/pkgs/applications/graphics/gimp/2.0/default.nix
index 9c44e94ef2d3..941221302b6c 100644
--- a/pkgs/applications/graphics/gimp/2.0/default.nix
+++ b/pkgs/applications/graphics/gimp/2.0/default.nix
@@ -40,7 +40,7 @@
   libxpm,
   glib-networking,
   libmypaint,
-  gexiv2,
+  gexiv2_0_10,
   harfbuzz,
   mypaint-brushes1,
   libwebp,
@@ -182,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     pango
     cairo
-    gexiv2
+    gexiv2_0_10
     harfbuzz
     isocodes
     freetype
diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 4a0ef5e72bb8..eedf62169fcd 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -57,7 +57,7 @@
   json-glib,
   libmypaint,
   llvmPackages,
-  gexiv2,
+  gexiv2_0_10,
   harfbuzz,
   makeFontsConf,
   mypaint-brushes,
@@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     cairo
     libarchive
-    gexiv2
+    gexiv2_0_10
     harfbuzz
     isocodes
     freetype
@@ -220,7 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
     gegl
     cairo
     pango
-    gexiv2
+    gexiv2_0_10
   ];
 
   strictDeps = true;
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index a2decfce52cd..3a25886dd1bf 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -346,7 +346,7 @@ lib.makeScope pkgs.newScope (
         with pkgs;
         [
           lensfun
-          gexiv2
+          gexiv2_0_10
         ]
         ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
       );
diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
index ef14a48b48cf..407222cbbc0a 100644
--- a/pkgs/by-name/en/entangle/package.nix
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -15,7 +15,7 @@
   dbus,
   elfutils,
   libepoxy,
-  gexiv2,
+  gexiv2_0_10,
   glib,
   gobject-introspection,
   gst_all_1,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libepoxy
     elfutils
-    gexiv2
+    gexiv2_0_10
     glib
     lerc
     gst_all_1.gst-plugins-base
diff --git a/pkgs/by-name/ge/gegl/package.nix b/pkgs/by-name/ge/gegl/package.nix
index e922e210584b..033179015bbb 100644
--- a/pkgs/by-name/ge/gegl/package.nix
+++ b/pkgs/by-name/ge/gegl/package.nix
@@ -26,7 +26,7 @@
   meson,
   ninja,
   libraw,
-  gexiv2,
+  gexiv2_0_10,
   libwebp,
   luajit,
   openexr,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     libraw
     libwebp
-    gexiv2
+    gexiv2_0_10
     openexr
     suitesparse
     vala
diff --git a/pkgs/by-name/ge/gexiv2/package.nix b/pkgs/by-name/ge/gexiv2/package.nix
deleted file mode 100644
index 2e7334fc42c6..000000000000
--- a/pkgs/by-name/ge/gexiv2/package.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  pkg-config,
-  exiv2,
-  glib,
-  gnome,
-  gobject-introspection,
-  vala,
-  gtk-doc,
-  docbook-xsl-nons,
-  docbook_xml_dtd_43,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gexiv2";
-  version = "0.14.6";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gexiv2/${lib.versions.majorMinor version}/gexiv2-${version}.tar.xz";
-    sha256 = "YGwoqq57Hz71yOq+Xn3/18WhyGbSW3Zx+4R/4oenK4s=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-    vala
-    gtk-doc
-    docbook-xsl-nons
-    docbook_xml_dtd_43
-    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.pygobject3 ]))
-  ]
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ];
-
-  buildInputs = [
-    glib
-  ];
-
-  propagatedBuildInputs = [
-    exiv2
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=true"
-    "-Dtests=true"
-  ];
-
-  doCheck = true;
-
-  preCheck =
-    let
-      libSuffix = if stdenv.hostPlatform.isDarwin then "2.dylib" else "so.2";
-    in
-    ''
-      # Our gobject-introspection patches make the shared library paths absolute
-      # in the GIR files. When running unit tests, the library is not yet installed,
-      # though, so we need to replace the absolute path with a local one during build.
-      # We are using a symlink that will be overridden during installation.
-      mkdir -p $out/lib
-      ln -s $PWD/gexiv2/libgexiv2.${libSuffix} $out/lib/libgexiv2.${libSuffix}
-    '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/GNOME/gexiv2";
-    description = "GObject wrapper around the Exiv2 photo metadata library";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.gnome ];
-  };
-}
diff --git a/pkgs/by-name/ge/gexiv2_0_10/package.nix b/pkgs/by-name/ge/gexiv2_0_10/package.nix
new file mode 100644
index 000000000000..70e8991d54bd
--- /dev/null
+++ b/pkgs/by-name/ge/gexiv2_0_10/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  pkg-config,
+  exiv2,
+  glib,
+  gnome,
+  gobject-introspection,
+  vala,
+  gtk-doc,
+  docbook-xsl-nons,
+  docbook_xml_dtd_43,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gexiv2";
+  version = "0.14.6";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gexiv2/${lib.versions.majorMinor version}/gexiv2-${version}.tar.xz";
+    sha256 = "YGwoqq57Hz71yOq+Xn3/18WhyGbSW3Zx+4R/4oenK4s=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    vala
+    gtk-doc
+    docbook-xsl-nons
+    docbook_xml_dtd_43
+    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.pygobject3 ]))
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ];
+
+  buildInputs = [
+    glib
+  ];
+
+  propagatedBuildInputs = [
+    exiv2
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+    "-Dtests=true"
+  ];
+
+  doCheck = true;
+
+  preCheck =
+    let
+      libSuffix = if stdenv.hostPlatform.isDarwin then "2.dylib" else "so.2";
+    in
+    ''
+      # Our gobject-introspection patches make the shared library paths absolute
+      # in the GIR files. When running unit tests, the library is not yet installed,
+      # though, so we need to replace the absolute path with a local one during build.
+      # We are using a symlink that will be overridden during installation.
+      mkdir -p $out/lib
+      ln -s $PWD/gexiv2/libgexiv2.${libSuffix} $out/lib/libgexiv2.${libSuffix}
+    '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "gexiv2_0_10";
+      packageName = pname;
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/GNOME/gexiv2";
+    description = "GObject wrapper around the Exiv2 photo metadata library";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.gnome ];
+  };
+}
diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
index f48f208862a5..4b9e6177b868 100644
--- a/pkgs/by-name/gr/gramps/package.nix
+++ b/pkgs/by-name/gr/gramps/package.nix
@@ -6,7 +6,7 @@
   python3Packages,
   glibcLocales,
   intltool,
-  gexiv2,
+  gexiv2_0_10,
   pango,
   gobject-introspection,
   wrapGAppsHook3,
@@ -75,7 +75,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     gtk3
     pango
-    gexiv2
+    gexiv2_0_10
   ]
   # Map support
   ++ lib.optionals enableOSM [
diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
index e676aeba5b12..084bdf38cbcc 100644
--- a/pkgs/by-name/ra/rapid-photo-downloader/package.nix
+++ b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
@@ -8,7 +8,7 @@
   gobject-introspection,
   libgudev,
   udisks,
-  gexiv2,
+  gexiv2_0_10,
   gst_all_1,
   libnotify,
   ifuse,
@@ -73,7 +73,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     gdk-pixbuf
-    gexiv2
+    gexiv2_0_10
     gst_all_1.gst-libav
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
index 29295e6bfa04..be19991b76b4 100644
--- a/pkgs/by-name/tu/tuba/package.nix
+++ b/pkgs/by-name/tu/tuba/package.nix
@@ -12,7 +12,7 @@
   gtk4,
   libadwaita,
   json-glib,
-  gexiv2,
+  gexiv2_0_10,
   glib,
   glib-networking,
   gnome,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gexiv2
+    gexiv2_0_10
     glib
     glib-networking
     gtksourceview5
diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
index 850a7200ce00..5ded3a85b428 100644
--- a/pkgs/by-name/va/variety/package.nix
+++ b/pkgs/by-name/va/variety/package.nix
@@ -2,7 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  gexiv2,
+  gexiv2_0_10,
   gobject-introspection,
   gtk3,
   hicolor-icon-theme,
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   buildInputs = [
-    gexiv2
+    gexiv2_0_10
     gtk3
     hicolor-icon-theme
     libnotify
diff --git a/pkgs/by-name/vi/viking/package.nix b/pkgs/by-name/vi/viking/package.nix
index 355687132041..fc726f7b40ae 100644
--- a/pkgs/by-name/vi/viking/package.nix
+++ b/pkgs/by-name/vi/viking/package.nix
@@ -22,7 +22,7 @@
   withGeoClue ? true,
   geoclue2,
   withGeoTag ? true,
-  gexiv2,
+  gexiv2_0_10,
   withMagic ? true,
   file,
   withMapnik ? false,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     xz # liblzma
   ]
   ++ lib.optional withGeoClue geoclue2
-  ++ lib.optional withGeoTag gexiv2
+  ++ lib.optional withGeoTag gexiv2_0_10
   ++ lib.optional withMagic file
   ++ lib.optional withMapnik mapnik
   ++ lib.optional withMBTiles sqlite
diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/pantheon-shell/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/pantheon-shell/default.nix
index f961f4497c91..f1ed1b554130 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/pantheon-shell/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/pantheon-shell/default.nix
@@ -11,7 +11,7 @@
   libadwaita,
   libgee,
   granite7,
-  gexiv2,
+  gexiv2_0_10,
   gnome-settings-daemon,
   elementary-settings-daemon,
   gtk4,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     elementary-settings-daemon
     gnome-settings-daemon
     gala
-    gexiv2
+    gexiv2_0_10
     glib
     granite7
     gtk4
diff --git a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
index a28ec005ee85..493a1af30111 100644
--- a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
@@ -13,7 +13,7 @@
   fwupd,
   gdk-pixbuf,
   geoclue2,
-  gexiv2,
+  gexiv2_0_10,
   glib,
   gnome-settings-daemon,
   gobject-introspection,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     fwupd
     gdk-pixbuf
     geoclue2
-    gexiv2
+    gexiv2_0_10
     glib
     gnome-settings-daemon # org.gnome.settings-daemon.* gschema
     gtk3
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8385add5e3c2..14ec29f3f0a4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -964,6 +964,7 @@ mapAliases {
   geos_3_9 = throw "geos_3_9 has been removed from nixpkgs. Please use a more recent 'geos' instead."; # Added 2025-09-21
   gepetto-viewer = throw "'gepetto-viewer' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gepetto-viewer-corba = throw "'gepetto-viewer-corba' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
+  gexiv2 = throw "'gexiv2' attribute has been removed from nixpkgs. Use a 'gexiv2_*' attribute with an explicit ABI version instead."; # Added 2026-09-04
   gfie = throw "'gfie' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   gfn-electron = throw "gfn-electron has been removed from Nixpkgs as it's abandoned upstream"; # Added 2025-11-05
   gfortran9 = throw "gfortran9 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
