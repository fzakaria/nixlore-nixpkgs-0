From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libunique3: migrate to by-name
Date: Wed, 12 Aug 2026 02:13:31 +0000
Message-ID: <551715.patch.5ff30b8211df@nixpkgs.nixlore.dev>
In-Reply-To: <551715@nixpkgs.nixlore.dev>
References: <551715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551715/commits/5ff30b8211df16b31d552c8618e21ed32f6f5722
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of removing libunique
---
 pkgs/by-name/li/libunique3/package.nix       | 52 ++++++++++++++++++++
 pkgs/development/libraries/libunique/3.x.nix | 52 --------------------
 pkgs/top-level/all-packages.nix              |  1 -
 3 files changed, 52 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/li/libunique3/package.nix
 delete mode 100644 pkgs/development/libraries/libunique/3.x.nix

diff --git a/pkgs/by-name/li/libunique3/package.nix b/pkgs/by-name/li/libunique3/package.nix
new file mode 100644
index 000000000000..e4aef35d3f17
--- /dev/null
+++ b/pkgs/by-name/li/libunique3/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  dbus,
+  dbus-glib,
+  gtk3,
+  gobject-introspection,
+  gtk-doc,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  libxslt,
+  libxml2,
+}:
+
+stdenv.mkDerivation rec {
+
+  majorVer = "3.0";
+  minorVer = "2";
+  version = "${majorVer}.${minorVer}";
+  pname = "libunique3";
+  srcName = "libunique-${version}";
+
+  src = fetchurl {
+    url = "https://ftp.gnome.org/pub/GNOME/sources/libunique/${majorVer}/${srcName}.tar.xz";
+    sha256 = "0f70lkw66v9cj72q0iw1s2546r6bwwcd8idcm3621fg2fgh2rw58";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gobject-introspection
+  ];
+  buildInputs = [
+    dbus
+    dbus-glib
+    gtk3
+    gtk-doc
+    docbook_xml_dtd_45
+    docbook_xsl
+    libxslt
+    libxml2
+  ];
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/Archive/unique";
+    description = "Library for writing single instance applications";
+    license = lib.licenses.lgpl21;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libunique/3.x.nix b/pkgs/development/libraries/libunique/3.x.nix
deleted file mode 100644
index e4aef35d3f17..000000000000
--- a/pkgs/development/libraries/libunique/3.x.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  dbus,
-  dbus-glib,
-  gtk3,
-  gobject-introspection,
-  gtk-doc,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  libxslt,
-  libxml2,
-}:
-
-stdenv.mkDerivation rec {
-
-  majorVer = "3.0";
-  minorVer = "2";
-  version = "${majorVer}.${minorVer}";
-  pname = "libunique3";
-  srcName = "libunique-${version}";
-
-  src = fetchurl {
-    url = "https://ftp.gnome.org/pub/GNOME/sources/libunique/${majorVer}/${srcName}.tar.xz";
-    sha256 = "0f70lkw66v9cj72q0iw1s2546r6bwwcd8idcm3621fg2fgh2rw58";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gobject-introspection
-  ];
-  buildInputs = [
-    dbus
-    dbus-glib
-    gtk3
-    gtk-doc
-    docbook_xml_dtd_45
-    docbook_xsl
-    libxslt
-    libxml2
-  ];
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/Archive/unique";
-    description = "Library for writing single instance applications";
-    license = lib.licenses.lgpl21;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08435f876070..6703ccb36504 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6080,7 +6080,6 @@ with pkgs;
   libunistring = callPackage ../development/libraries/libunistring { };
 
   libunique = callPackage ../development/libraries/libunique { };
-  libunique3 = callPackage ../development/libraries/libunique/3.x.nix { };
 
   libusb-compat-0_1 = callPackage ../development/libraries/libusb-compat/0.1.nix { };
 
