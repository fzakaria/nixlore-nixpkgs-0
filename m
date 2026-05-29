From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libchamplain: remove libsoup 2.4 variant
Date: Fri, 29 May 2026 18:45:17 +0000
Message-ID: <525672.patch.712019280839@nixpkgs.nixlore.dev>
In-Reply-To: <525672@nixpkgs.nixlore.dev>
References: <525672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525672/commits/7120192808393c57284df8fd54fbacf63139e834
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libchamplain` has referred to the version that links to libsoup 2.4 by
default, and has thus been marked insecure for quite some time. All of
the (few) dependents support building with the libsoup 3 version, so we
drop the insecure version entirely.
---
 pkgs/by-name/li/libchamplain/package.nix      | 98 -------------------
 .../li/libchamplain_libsoup3/package.nix      | 96 ++++++++++++++++++
 pkgs/by-name/li/lifeograph/package.nix        |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 99 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/by-name/li/libchamplain/package.nix
 create mode 100644 pkgs/by-name/li/libchamplain_libsoup3/package.nix

diff --git a/pkgs/by-name/li/libchamplain/package.nix b/pkgs/by-name/li/libchamplain/package.nix
deleted file mode 100644
index 547aa3902c56..000000000000
--- a/pkgs/by-name/li/libchamplain/package.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  meson,
-  ninja,
-  vala,
-  gtk-doc,
-  docbook_xsl,
-  docbook_xml_dtd_412,
-  pkg-config,
-  glib,
-  gtk3,
-  cairo,
-  sqlite,
-  gnome,
-  clutter-gtk,
-  libsoup_2_4,
-  libsoup_3,
-  gobject-introspection, # , libmemphis
-  withLibsoup3 ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libchamplain";
-  version = "0.12.21";
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "qRXNFyoMUpRMVXn8tGg/ioeMVxv16SglS12v78cn5ac=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-    vala
-  ]
-  ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-    gtk-doc
-    docbook_xsl
-    docbook_xml_dtd_412
-  ];
-
-  buildInputs = [
-    sqlite
-    (if withLibsoup3 then libsoup_3 else libsoup_2_4)
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    gtk3
-    cairo
-    clutter-gtk
-  ];
-
-  mesonFlags = [
-    (lib.mesonBool "gtk_doc" (stdenv.buildPlatform == stdenv.hostPlatform))
-    "-Dvapi=true"
-    (lib.mesonBool "libsoup3" withLibsoup3)
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libchamplain";
-      attrPath = "libchamplain_libsoup3";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/GNOME/libchamplain";
-    license = lib.licenses.lgpl2Plus;
-
-    description = "C library providing a ClutterActor to display maps";
-
-    longDescription = ''
-      libchamplain is a C library providing a ClutterActor to display
-       maps.  It also provides a GTK widget to display maps in GTK
-       applications.  Python and Perl bindings are also available.  It
-       supports numerous free map sources such as OpenStreetMap,
-       OpenCycleMap, OpenAerialMap, and Maps for free.
-    '';
-
-    teams = lib.optionals withLibsoup3 [
-      lib.teams.gnome
-      lib.teams.pantheon
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/li/libchamplain_libsoup3/package.nix b/pkgs/by-name/li/libchamplain_libsoup3/package.nix
new file mode 100644
index 000000000000..0f1449b98c9a
--- /dev/null
+++ b/pkgs/by-name/li/libchamplain_libsoup3/package.nix
@@ -0,0 +1,96 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  meson,
+  ninja,
+  vala,
+  gtk-doc,
+  docbook_xsl,
+  docbook_xml_dtd_412,
+  pkg-config,
+  glib,
+  gtk3,
+  cairo,
+  sqlite,
+  gnome,
+  clutter-gtk,
+  libsoup_3,
+  gobject-introspection, # , libmemphis
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libchamplain";
+  version = "0.12.21";
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "qRXNFyoMUpRMVXn8tGg/ioeMVxv16SglS12v78cn5ac=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    vala
+  ]
+  ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+    gtk-doc
+    docbook_xsl
+    docbook_xml_dtd_412
+  ];
+
+  buildInputs = [
+    sqlite
+    libsoup_3
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gtk3
+    cairo
+    clutter-gtk
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "gtk_doc" (stdenv.buildPlatform == stdenv.hostPlatform))
+    "-Dvapi=true"
+    (lib.mesonBool "libsoup3" true)
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libchamplain";
+      attrPath = "libchamplain_libsoup3";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/GNOME/libchamplain";
+    license = lib.licenses.lgpl2Plus;
+
+    description = "C library providing a ClutterActor to display maps";
+
+    longDescription = ''
+      libchamplain is a C library providing a ClutterActor to display
+       maps.  It also provides a GTK widget to display maps in GTK
+       applications.  Python and Perl bindings are also available.  It
+       supports numerous free map sources such as OpenStreetMap,
+       OpenCycleMap, OpenAerialMap, and Maps for free.
+    '';
+
+    teams = [
+      lib.teams.gnome
+      lib.teams.pantheon
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
index 2e0d441dd900..5542cc8815ce 100644
--- a/pkgs/by-name/li/lifeograph/package.nix
+++ b/pkgs/by-name/li/lifeograph/package.nix
@@ -8,7 +8,7 @@
   wrapGAppsHook4,
   enchant,
   gtkmm4,
-  libchamplain,
+  libchamplain_libsoup3,
   libgcrypt,
   shared-mime-info,
   libshumate,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgcrypt
     enchant
     gtkmm4
-    (libchamplain.override { withLibsoup3 = true; })
+    libchamplain_libsoup3
     libshumate
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3d4c509b845b..5f135c716fcb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1108,6 +1108,7 @@ mapAliases {
   libbpf_1 = throw "'libbpf_1' has been renamed to/replaced by 'libbpf'"; # Converted to throw 2025-10-27
   libbson = throw "'libbson' has been renamed to/replaced by 'mongoc'"; # Converted to throw 2025-10-27
   libcef = throw "'libcef' has been removed, as no packages depend on it"; # Added 2025-11-06
+  libchamplain = throw "'libchamplain' has been removed due to reliance on insecure libsoup 2.4. Consider using 'libchamplain_libsoup3' instead"; # Added 2026-05-29
   libdbiDrivers = warnAlias "'libdbiDrivers' has been renamed to 'libdbi-drivers'" libdbi-drivers; # Added 2026-02-08
   libdbiDriversBase = warnAlias "'libdbiDriversBase' has been renamed to 'libdbi-drivers-base'" libdbi-drivers-base; # Added 2026-02-08
   libdevil = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 830b6b0ce329..4ef70e0d4c57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6432,8 +6432,6 @@ with pkgs;
     else
       pkgs.libcanberra-gtk2;
 
-  libchamplain_libsoup3 = libchamplain.override { withLibsoup3 = true; };
-
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
 
   libdbi-drivers-base = libdbi-drivers.override {
