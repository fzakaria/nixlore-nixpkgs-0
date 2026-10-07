From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firewalld: fix filenames under share/locale/*/LC_MESSAGES
Date: Wed, 07 Oct 2026 13:40:27 +0000
Message-ID: <571323.patch.1f494ad75702@nixpkgs.nixlore.dev>
In-Reply-To: <571323@nixpkgs.nixlore.dev>
References: <571323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571323/commits/1f494ad75702fe7b7e7d15dbd6dfc0effe1bf1b0
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/gettext-0.25.patch | 14 --------------
 pkgs/by-name/fi/firewalld/package.nix        |  6 +++++-
 2 files changed, 5 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/by-name/fi/firewalld/gettext-0.25.patch

diff --git a/pkgs/by-name/fi/firewalld/gettext-0.25.patch b/pkgs/by-name/fi/firewalld/gettext-0.25.patch
deleted file mode 100644
index 0205e1914d52..000000000000
--- a/pkgs/by-name/fi/firewalld/gettext-0.25.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/configure.ac
-+++ b/configure.ac
-@@ -152,8 +152,10 @@
- AC_SUBST([GETTEXT_PACKAGE], '[PKG_NAME]')
- AC_DEFINE_UNQUOTED([GETTEXT_PACKAGE], ["$GETTEXT_PACKAGE"],)
- 
-+AM_GNU_GETTEXT_VERSION([0.22.5])
-+AM_GNU_GETTEXT([external])
-+
- IT_PROG_INTLTOOL([0.35.0], [no-xml])
--AM_PO_SUBDIRS
- 
- AC_CONFIG_COMMANDS([xsl-cleanup],,[rm -f doc/xml/transform-*.xsl])
- 
diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index a98ed2ff03ab..68f16b881f9e 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   autoconf,
   automake,
   docbook_xml_dtd_42,
@@ -60,7 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./respect-xml-catalog-files-var.patch
     ./specify-localedir.patch
 
-    ./gettext-0.25.patch
+    (fetchpatch2 {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/firewalld/-/raw/5f2f37e3018835d0183ca44bc4467b3a096edec7/fix_gettext_domain.patch";
+      hash = "sha256-cZnat9fAVktgDn3rdKOLCbK27ddcKW7o2KuKAm8GV8Y=";
+    })
   ]
   ++ lib.optional withGui ./nm-connection-editor.patch;
 
