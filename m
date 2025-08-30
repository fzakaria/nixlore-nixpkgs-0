From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lxrandr: move from lxde.lxrandr
Date: Sat, 30 Aug 2025 22:35:59 +0000
Message-ID: <438741.patch.02fbf7e201db@nixpkgs.nixlore.dev>
In-Reply-To: <438741@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741/commits/02fbf7e201db4b442c70ee0f5d072e83c5b67e6f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxrandr/package.nix           | 61 +++++++++++++++++++
 .../respect-xml-catalog-files-var.patch       | 15 +++++
 pkgs/desktops/lxde/core/lxrandr/default.nix   | 61 -------------------
 .../respect-xml-catalog-files-var.patch       | 15 -----
 pkgs/desktops/lxde/default.nix                |  2 +-
 pkgs/top-level/all-packages.nix               |  1 -
 6 files changed, 77 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxrandr/package.nix
 create mode 100644 pkgs/by-name/lx/lxrandr/respect-xml-catalog-files-var.patch
 delete mode 100644 pkgs/desktops/lxde/core/lxrandr/default.nix
 delete mode 100644 pkgs/desktops/lxde/core/lxrandr/respect-xml-catalog-files-var.patch

diff --git a/pkgs/by-name/lx/lxrandr/package.nix b/pkgs/by-name/lx/lxrandr/package.nix
new file mode 100644
index 000000000000..2399a5c327d9
--- /dev/null
+++ b/pkgs/by-name/lx/lxrandr/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  intltool,
+  gtk2,
+  libX11,
+  xrandr,
+  withGtk3 ? false,
+  gtk3,
+  autoreconfHook,
+  libxslt,
+  docbook_xsl,
+  docbook_xml_dtd_412,
+  libxml2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lxrandr";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxrandr";
+    tag = finalAttrs.version;
+    hash = "sha256-EGUnvV1FqQUJkjGwxgVecXOohAu8Qa8Prgk6xZfJBe4=";
+  };
+
+  configureFlags = [
+    "--enable-man"
+  ]
+  ++ lib.optional withGtk3 "--enable-gtk3";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    intltool
+    libxslt
+    libxml2
+    docbook_xml_dtd_412
+    docbook_xsl
+  ];
+
+  patches = [ ./respect-xml-catalog-files-var.patch ];
+
+  buildInputs = [
+    libX11
+    xrandr
+    (if withGtk3 then gtk3 else gtk2)
+  ];
+
+  meta = {
+    description = "Standard screen manager of LXDE";
+    mainProgram = "lxrandr";
+    homepage = "https://lxde.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ rawkode ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/lx/lxrandr/respect-xml-catalog-files-var.patch b/pkgs/by-name/lx/lxrandr/respect-xml-catalog-files-var.patch
new file mode 100644
index 000000000000..598f506118f2
--- /dev/null
+++ b/pkgs/by-name/lx/lxrandr/respect-xml-catalog-files-var.patch
@@ -0,0 +1,15 @@
+diff --git a/acinclude.m4 b/acinclude.m4
+index be626c5..b449b1b 100644
+--- a/acinclude.m4
++++ b/acinclude.m4
+@@ -40,8 +40,8 @@ AC_DEFUN([JH_CHECK_XML_CATALOG],
+ [
+   AC_REQUIRE([JH_PATH_XML_CATALOG],[JH_PATH_XML_CATALOG(,[:])])dnl
+   AC_MSG_CHECKING([for ifelse([$2],,[$1],[$2]) in XML catalog])
+-  if $jh_found_xmlcatalog && \
+-     AC_RUN_LOG([$XMLCATALOG --noout "$XML_CATALOG_FILE" "$1" >&2]); then
++  # empty argument forces libxml to use XML_CATALOG_FILES variable
++  if AC_RUN_LOG([$XMLCATALOG --noout "" "$1" >&2]); then
+     AC_MSG_RESULT([found])
+     ifelse([$3],,,[$3
+ ])dnl
diff --git a/pkgs/desktops/lxde/core/lxrandr/default.nix b/pkgs/desktops/lxde/core/lxrandr/default.nix
deleted file mode 100644
index 2399a5c327d9..000000000000
--- a/pkgs/desktops/lxde/core/lxrandr/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  intltool,
-  gtk2,
-  libX11,
-  xrandr,
-  withGtk3 ? false,
-  gtk3,
-  autoreconfHook,
-  libxslt,
-  docbook_xsl,
-  docbook_xml_dtd_412,
-  libxml2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lxrandr";
-  version = "0.3.3";
-
-  src = fetchFromGitHub {
-    owner = "lxde";
-    repo = "lxrandr";
-    tag = finalAttrs.version;
-    hash = "sha256-EGUnvV1FqQUJkjGwxgVecXOohAu8Qa8Prgk6xZfJBe4=";
-  };
-
-  configureFlags = [
-    "--enable-man"
-  ]
-  ++ lib.optional withGtk3 "--enable-gtk3";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    intltool
-    libxslt
-    libxml2
-    docbook_xml_dtd_412
-    docbook_xsl
-  ];
-
-  patches = [ ./respect-xml-catalog-files-var.patch ];
-
-  buildInputs = [
-    libX11
-    xrandr
-    (if withGtk3 then gtk3 else gtk2)
-  ];
-
-  meta = {
-    description = "Standard screen manager of LXDE";
-    mainProgram = "lxrandr";
-    homepage = "https://lxde.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ rawkode ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/lxde/core/lxrandr/respect-xml-catalog-files-var.patch b/pkgs/desktops/lxde/core/lxrandr/respect-xml-catalog-files-var.patch
deleted file mode 100644
index 598f506118f2..000000000000
--- a/pkgs/desktops/lxde/core/lxrandr/respect-xml-catalog-files-var.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/acinclude.m4 b/acinclude.m4
-index be626c5..b449b1b 100644
---- a/acinclude.m4
-+++ b/acinclude.m4
-@@ -40,8 +40,8 @@ AC_DEFUN([JH_CHECK_XML_CATALOG],
- [
-   AC_REQUIRE([JH_PATH_XML_CATALOG],[JH_PATH_XML_CATALOG(,[:])])dnl
-   AC_MSG_CHECKING([for ifelse([$2],,[$1],[$2]) in XML catalog])
--  if $jh_found_xmlcatalog && \
--     AC_RUN_LOG([$XMLCATALOG --noout "$XML_CATALOG_FILE" "$1" >&2]); then
-+  # empty argument forces libxml to use XML_CATALOG_FILES variable
-+  if AC_RUN_LOG([$XMLCATALOG --noout "" "$1" >&2]); then
-     AC_MSG_RESULT([found])
-     ifelse([$3],,,[$3
- ])dnl
diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
index 3b701cadd12b..2c8a62e959ab 100644
--- a/pkgs/desktops/lxde/default.nix
+++ b/pkgs/desktops/lxde/default.nix
@@ -22,7 +22,7 @@ lib.makeScope pkgs.newScope (
       gtk2 = gtk2-x11;
     };
 
-    lxrandr = callPackage ./core/lxrandr { };
+    lxrandr = throw "'lxrandr' has been moved to top-level."; # added 2025-08-31
 
     lxsession = callPackage ./core/lxsession { };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 325ae8a848eb..bced3ec81eb4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14428,7 +14428,6 @@ with pkgs;
     lxappearance-gtk2
     lxmenu-data
     lxpanel
-    lxrandr
     lxsession
     lxtask
     ;
