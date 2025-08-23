From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] lxde.lxrandr: 0.3.2 -> 0.3.3
Date: Sat, 23 Aug 2025 07:38:26 +0000
Message-ID: <436105.patch.ba6c6c9b05fe@nixpkgs.nixlore.dev>
In-Reply-To: <436105@nixpkgs.nixlore.dev>
References: <436105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105/commits/ba6c6c9b05fe7b2776fb6615fde83946b9e972db
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxde/core/lxrandr/default.nix   | 42 +++++++++++++------
 .../respect-xml-catalog-files-var.patch       | 15 +++++++
 2 files changed, 45 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/desktops/lxde/core/lxrandr/respect-xml-catalog-files-var.patch

diff --git a/pkgs/desktops/lxde/core/lxrandr/default.nix b/pkgs/desktops/lxde/core/lxrandr/default.nix
index 2e395e8c10fa..2399a5c327d9 100644
--- a/pkgs/desktops/lxde/core/lxrandr/default.nix
+++ b/pkgs/desktops/lxde/core/lxrandr/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   intltool,
   gtk2,
@@ -9,35 +9,53 @@
   xrandr,
   withGtk3 ? false,
   gtk3,
+  autoreconfHook,
+  libxslt,
+  docbook_xsl,
+  docbook_xml_dtd_412,
+  libxml2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lxrandr";
-  version = "0.3.2";
+  version = "0.3.3";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/lxde/${pname}-${version}.tar.xz";
-    sha256 = "04n3vgh3ix12p8jfs4w0dyfq3anbjy33h7g53wbbqqc0f74xyplb";
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxrandr";
+    tag = finalAttrs.version;
+    hash = "sha256-EGUnvV1FqQUJkjGwxgVecXOohAu8Qa8Prgk6xZfJBe4=";
   };
 
-  configureFlags = lib.optional withGtk3 "--enable-gtk3";
+  configureFlags = [
+    "--enable-man"
+  ]
+  ++ lib.optional withGtk3 "--enable-gtk3";
 
   nativeBuildInputs = [
+    autoreconfHook
     pkg-config
     intltool
+    libxslt
+    libxml2
+    docbook_xml_dtd_412
+    docbook_xsl
   ];
+
+  patches = [ ./respect-xml-catalog-files-var.patch ];
+
   buildInputs = [
     libX11
     xrandr
     (if withGtk3 then gtk3 else gtk2)
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Standard screen manager of LXDE";
     mainProgram = "lxrandr";
     homepage = "https://lxde.org/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ rawkode ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ rawkode ];
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/desktops/lxde/core/lxrandr/respect-xml-catalog-files-var.patch b/pkgs/desktops/lxde/core/lxrandr/respect-xml-catalog-files-var.patch
new file mode 100644
index 000000000000..598f506118f2
--- /dev/null
+++ b/pkgs/desktops/lxde/core/lxrandr/respect-xml-catalog-files-var.patch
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
