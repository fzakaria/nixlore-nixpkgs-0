From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] cvs-fast-export: enable structuredAttrs, use hash
Date: Mon, 23 Nov 2026 21:26:06 +0000
Message-ID: <592270.patch.30832465edba@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/30832465edbad01a78b312c008e79f1c76451f24
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvs-fast-export/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cv/cvs-fast-export/package.nix b/pkgs/by-name/cv/cvs-fast-export/package.nix
index 07338a107e3d..fc0270dd291a 100644
--- a/pkgs/by-name/cv/cvs-fast-export/package.nix
+++ b/pkgs/by-name/cv/cvs-fast-export/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "http://www.catb.org/~esr/cvs-fast-export/cvs-fast-export-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-YZF2QebWbvn/N9pLpccudZsFHzocJp/3M0Gx9p7fQ5Y=";
+    hash = "sha256-YZF2QebWbvn/N9pLpccudZsFHzocJp/3M0Gx9p7fQ5Y=";
   };
 
   strictDeps = true;
@@ -35,13 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
   '';
 
-  preBuild = ''
-    makeFlagsArray=(
-      XML_CATALOG_FILES="${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml"
-      LIBS=""
-      prefix="$out"
-    )
-  '';
+  makeFlags = [
+    "XML_CATALOG_FILES=${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml"
+    "LIBS="
+    "prefix=$(out)"
+  ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
     NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
@@ -60,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     }
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Export an RCS or CVS history as a fast-import stream";
     license = lib.licenses.gpl2Plus;
