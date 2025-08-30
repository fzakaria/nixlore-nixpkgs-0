From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lxsession: move from lxde.lxsession
Date: Sat, 30 Aug 2025 22:36:01 +0000
Message-ID: <438741.patch.98e2c2d56dd9@nixpkgs.nixlore.dev>
In-Reply-To: <438741@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741/commits/98e2c2d56dd9ec149b7d2f03f789e191d879dbf5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxsession/package.nix         | 68 +++++++++++++++++++
 .../repect-xml-catalog-file-var.patch         | 13 ++++
 pkgs/desktops/lxde/core/lxsession/default.nix | 68 -------------------
 .../repect-xml-catalog-file-var.patch         | 13 ----
 pkgs/desktops/lxde/default.nix                |  2 +-
 pkgs/top-level/all-packages.nix               |  1 -
 6 files changed, 82 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxsession/package.nix
 create mode 100644 pkgs/by-name/lx/lxsession/repect-xml-catalog-file-var.patch
 delete mode 100644 pkgs/desktops/lxde/core/lxsession/default.nix
 delete mode 100644 pkgs/desktops/lxde/core/lxsession/repect-xml-catalog-file-var.patch

diff --git a/pkgs/by-name/lx/lxsession/package.nix b/pkgs/by-name/lx/lxsession/package.nix
new file mode 100644
index 000000000000..2395e96c45db
--- /dev/null
+++ b/pkgs/by-name/lx/lxsession/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  docbook_xml_dtd_412,
+  docbook_xsl,
+  intltool,
+  libxml2,
+  libxslt,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk2-x11,
+  libX11,
+  polkit,
+  vala,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lxsession";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxsession";
+    tag = finalAttrs.version;
+    hash = "sha256-3RnRF4oMCtZbIraHVqEPnkviAkELq7uYqyHY0uCf/lU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    intltool
+    libxml2
+    libxslt
+    pkg-config
+    wrapGAppsHook3
+    docbook_xml_dtd_412
+    docbook_xsl
+  ];
+
+  buildInputs = [
+    gtk2-x11
+    libX11
+    polkit
+    vala
+  ];
+
+  configureFlags = [
+    "--enable-man"
+    "--disable-buildin-clipboard"
+    "--disable-buildin-polkit"
+  ];
+
+  postPatch = ''
+    mkdir -p m4
+  '';
+
+  patches = [ ./repect-xml-catalog-file-var.patch ];
+
+  meta = {
+    homepage = "https://wiki.lxde.org/en/LXSession";
+    description = "Classic LXDE session manager";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.shamilton ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lxsession";
+  };
+})
diff --git a/pkgs/by-name/lx/lxsession/repect-xml-catalog-file-var.patch b/pkgs/by-name/lx/lxsession/repect-xml-catalog-file-var.patch
new file mode 100644
index 000000000000..330bdcb72550
--- /dev/null
+++ b/pkgs/by-name/lx/lxsession/repect-xml-catalog-file-var.patch
@@ -0,0 +1,13 @@
+--- a/acinclude.m4	2025-08-24 00:39:08.807857027 +0200
++++ b/acinclude.m4	2025-08-24 00:49:23.043780737 +0200
+@@ -40,8 +40,8 @@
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
diff --git a/pkgs/desktops/lxde/core/lxsession/default.nix b/pkgs/desktops/lxde/core/lxsession/default.nix
deleted file mode 100644
index 2395e96c45db..000000000000
--- a/pkgs/desktops/lxde/core/lxsession/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  docbook_xml_dtd_412,
-  docbook_xsl,
-  intltool,
-  libxml2,
-  libxslt,
-  pkg-config,
-  wrapGAppsHook3,
-  gtk2-x11,
-  libX11,
-  polkit,
-  vala,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lxsession";
-  version = "0.5.6";
-
-  src = fetchFromGitHub {
-    owner = "lxde";
-    repo = "lxsession";
-    tag = finalAttrs.version;
-    hash = "sha256-3RnRF4oMCtZbIraHVqEPnkviAkELq7uYqyHY0uCf/lU=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    intltool
-    libxml2
-    libxslt
-    pkg-config
-    wrapGAppsHook3
-    docbook_xml_dtd_412
-    docbook_xsl
-  ];
-
-  buildInputs = [
-    gtk2-x11
-    libX11
-    polkit
-    vala
-  ];
-
-  configureFlags = [
-    "--enable-man"
-    "--disable-buildin-clipboard"
-    "--disable-buildin-polkit"
-  ];
-
-  postPatch = ''
-    mkdir -p m4
-  '';
-
-  patches = [ ./repect-xml-catalog-file-var.patch ];
-
-  meta = {
-    homepage = "https://wiki.lxde.org/en/LXSession";
-    description = "Classic LXDE session manager";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.shamilton ];
-    platforms = lib.platforms.linux;
-    mainProgram = "lxsession";
-  };
-})
diff --git a/pkgs/desktops/lxde/core/lxsession/repect-xml-catalog-file-var.patch b/pkgs/desktops/lxde/core/lxsession/repect-xml-catalog-file-var.patch
deleted file mode 100644
index 330bdcb72550..000000000000
--- a/pkgs/desktops/lxde/core/lxsession/repect-xml-catalog-file-var.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/acinclude.m4	2025-08-24 00:39:08.807857027 +0200
-+++ b/acinclude.m4	2025-08-24 00:49:23.043780737 +0200
-@@ -40,8 +40,8 @@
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
index 75d78e3e3d73..82c271cbd209 100644
--- a/pkgs/desktops/lxde/default.nix
+++ b/pkgs/desktops/lxde/default.nix
@@ -22,7 +22,7 @@ lib.makeScope pkgs.newScope (
 
     lxrandr = throw "'lxrandr' has been moved to top-level."; # added 2025-08-31
 
-    lxsession = callPackage ./core/lxsession { };
+    lxsession = throw "'lxsession' has been moved to top-level."; # added 2025-08-31
 
     lxtask = callPackage ./core/lxtask { };
   }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bef4b128e4c9..32e309891a97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14427,7 +14427,6 @@ with pkgs;
     lxappearance
     lxappearance-gtk2
     lxmenu-data
-    lxsession
     lxtask
     ;
 
