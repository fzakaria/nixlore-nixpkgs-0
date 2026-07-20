From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sssd: enable __structuredAttrs, strictDeps
Date: Mon, 20 Jul 2026 12:12:30 +0000
Message-ID: <543831.patch.f9de68cf6908@nixpkgs.nixlore.dev>
In-Reply-To: <543831@nixpkgs.nixlore.dev>
References: <543831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543831/commits/f9de68cf6908ac9b23645fbd68f3b39a445e767f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sssd/package.nix | 35 +++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 91b66f7eb88a..3400d2018fc8 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -7,6 +7,7 @@
   glibc,
   adcli,
   augeas,
+  bashNonInteractive,
   dnsutils,
   c-ares,
   curl,
@@ -67,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "sssd";
   version = "2.13.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "SSSD";
     repo = "sssd";
@@ -91,11 +95,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   separateDebugInfo = true;
 
-  # Something is looking for <libxml/foo.h> instead of <libxml2/libxml/foo.h>
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-DRENEWAL_PROG_PATH=\"${adcli}/bin/adcli\""
-    "-I${libxml2.dev}/include/libxml2"
-  ];
+  env = {
+    # Something is looking for <libxml/foo.h> instead of <libxml2/libxml/foo.h>
+    NIX_CFLAGS_COMPILE = toString [
+      "-DRENEWAL_PROG_PATH=\"${adcli}/bin/adcli\""
+      "-I${libxml2.dev}/include/libxml2"
+    ];
+    KRB5_CONFIG = lib.getExe' (lib.getDev libkrb5) "krb5-config";
+    NSUPDATE = lib.getExe' dnsutils "nsupdate";
+    XMLLINT = lib.getExe' libxml2 "xmllint";
+    XSLTPROC = lib.getExe' libxslt "xsltproc";
+  };
 
   preConfigure = ''
     export SGML_CATALOG_FILES="${docbookFiles}"
@@ -134,10 +144,18 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     doxygen
+    (python3.withPackages (
+      p: with p; [
+        setuptools
+        distutils
+        python-ldap
+      ]
+    ))
   ];
 
   buildInputs = [
     augeas
+    bashNonInteractive
     dnsutils
     c-ares
     curl
@@ -150,13 +168,6 @@ stdenv.mkDerivation (finalAttrs: {
     samba
     nfs-utils
     p11-kit
-    (python3.withPackages (
-      p: with p; [
-        setuptools
-        distutils
-        python-ldap
-      ]
-    ))
     popt
     talloc
     tdb
