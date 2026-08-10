From: "Ar4m1s" <Ar4m1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 9.11.0 -> 9.13.0
Date: Mon, 10 Aug 2026 17:00:55 +0000
Message-ID: <549154.c5243395537@nixpkgs.nixlore.dev>
In-Reply-To: <549154@nixpkgs.nixlore.dev>
References: <549154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549154#issuecomment-5243395537
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works, but is a bit of a workaround, the feedparser_sgmllib python package should be upstreamed instead of course.
```patch
diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index f8eccc4985aa..372954d463e2 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -40,11 +40,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "9.12.0";
+  version = "9.13.0";

   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-bitJ4iEPQHMLuaeevZEI6MHZ4sizSrChqe8j+TaxIO0=";
+    hash = "sha256-ONfYjXq8vGLG/jV1SD+1STzpYtJhqXihpNtNWLxLN5M=";
   };

   patches =
@@ -111,6 +111,19 @@ stdenv.mkDerivation (finalAttrs: {
     (python3Packages.python.withPackages (
       ps:
       with ps;
+      let
+        feedparser-sgmllib = buildPythonPackage rec {
+          pname = "feedparser_sgmllib";
+          version = "2.1.0";
+          pyproject = true;
+          src = fetchPypi {
+            inherit pname version;
+            hash = "sha256-YfrPKRjEOJtbAHFPdsXgNDH/zZTNH1HWV+3WzXw5ZXk=";
+          };
+          build-system = [ setuptools ];
+          dependencies = [ poetry-core ];
+        };
+      in
       [
         (apsw.overrideAttrs (_oldAttrs: {
           setupPyBuildFlags = [ "--enable=load_extension" ];
@@ -123,6 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
         dnspython
         faust-cchardet
         feedparser
+        feedparser-sgmllib
         html2text
         html5-parser
         lxml
``
