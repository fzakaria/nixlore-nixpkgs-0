From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mediagoblin: revert setuptools override in paste, pin setuptools_80
Date: Tue, 24 Nov 2026 07:07:50 +0000
Message-ID: <592453.patch.1bfe6c4f59d2@nixpkgs.nixlore.dev>
In-Reply-To: <592453@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453/commits/1bfe6c4f59d24482543d587b30659e5607f9ba11
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paste 3.11.0 no longer uses pkg_resources, but mediagoblin itself still
does, so pin setuptools_80 for mediagoblin directly.
---
 pkgs/by-name/me/mediagoblin/package.nix | 38 +++++++++++--------------
 1 file changed, 16 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
index eb956ae26a84..41be58412029 100644
--- a/pkgs/by-name/me/mediagoblin/package.nix
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -5,19 +5,11 @@
   gobject-introspection,
   gst_all_1,
   poppler-utils,
-  python3Packages,
+  python3,
   lndir,
 }:
 
 let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      paste = prev.paste.override { setuptools = prev.setuptools_80; };
-    }
-  );
-
-  inherit (pythonPackages.python) sitePackages;
-
   version = "0.15.0";
   src = fetchFromSourcehut {
     owner = "~mediagoblin";
@@ -41,7 +33,7 @@ let
     '';
   };
 in
-pythonPackages.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   format = "setuptools";
   pname = "mediagoblin";
   inherit version src;
@@ -59,15 +51,15 @@ pythonPackages.buildPythonApplication rec {
 
   nativeBuildInputs = [
     gobject-introspection
-    pythonPackages.babel
+    python3.pkgs.babel
     lndir
   ];
 
-  build-system = with pythonPackages; [
-    setuptools
+  build-system = with python3.pkgs; [
+    setuptools_80
   ];
 
-  dependencies = with pythonPackages; [
+  dependencies = with python3.pkgs; [
     alembic
     babel
     bcrypt
@@ -88,6 +80,7 @@ pythonPackages.buildPythonApplication rec {
     pyld
     python-dateutil
     requests
+    setuptools_80
     soundfile
     sqlalchemy
     unidecode
@@ -102,7 +95,7 @@ pythonPackages.buildPythonApplication rec {
   ];
 
   optional-dependencies =
-    with pythonPackages;
+    with python3.pkgs;
     let
       # not really documented in python build system
       gst = with gst_all_1; [
@@ -129,16 +122,16 @@ pythonPackages.buildPythonApplication rec {
   '';
 
   postInstall = ''
-    lndir -silent ${extlib}/node_modules $out/${sitePackages}/mediagoblin/static/extlib/
+    lndir -silent ${extlib}/node_modules $out/${python3.sitePackages}/mediagoblin/static/extlib/
 
-    ln -rs $out/${sitePackages}/mediagoblin/static/extlib/jquery/dist/jquery.js $out/${sitePackages}/mediagoblin/static/js/extlib/jquery.js
-    ln -rs $out/${sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.css $out/${sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.css
-    ln -rs $out/${sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.js $out/${sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.js
-    ln -rs $out/${sitePackages}/mediagoblin/static/extlib/leaflet/dist/images/ $out/${sitePackages}/mediagoblin/static/extlib/leaflet/
+    ln -rs $out/${python3.sitePackages}/mediagoblin/static/extlib/jquery/dist/jquery.js $out/${python3.sitePackages}/mediagoblin/static/js/extlib/jquery.js
+    ln -rs $out/${python3.sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.css $out/${python3.sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.css
+    ln -rs $out/${python3.sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.js $out/${python3.sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.js
+    ln -rs $out/${python3.sitePackages}/mediagoblin/static/extlib/leaflet/dist/images/ $out/${python3.sitePackages}/mediagoblin/static/extlib/leaflet/
   '';
 
   nativeCheckInputs =
-    with pythonPackages;
+    with python3.pkgs;
     [
       pytest-forked
       pytest-xdist
@@ -152,7 +145,8 @@ pythonPackages.buildPythonApplication rec {
   pythonImportsCheck = [ "mediagoblin" ];
 
   passthru = {
-    inherit extlib pythonPackages;
+    inherit extlib;
+    python = python3;
   };
 
   meta = {
