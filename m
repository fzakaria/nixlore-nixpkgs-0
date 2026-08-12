From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediagoblin: fix build by overriding setuptools used in paste
Date: Wed, 12 Aug 2026 09:05:29 +0000
Message-ID: <551794.patch.ba6bdf8296d9@nixpkgs.nixlore.dev>
In-Reply-To: <551794@nixpkgs.nixlore.dev>
References: <551794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551794/commits/ba6bdf8296d9efe750b6ffcc9e96a0c2fc680273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediagoblin/package.nix | 34 +++++++++++++++----------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
index 891df2daecd3..eb956ae26a84 100644
--- a/pkgs/by-name/me/mediagoblin/package.nix
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -5,12 +5,18 @@
   gobject-introspection,
   gst_all_1,
   poppler-utils,
-  python3,
+  python3Packages,
   lndir,
 }:
 
 let
-  python = python3;
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      paste = prev.paste.override { setuptools = prev.setuptools_80; };
+    }
+  );
+
+  inherit (pythonPackages.python) sitePackages;
 
   version = "0.15.0";
   src = fetchFromSourcehut {
@@ -35,7 +41,7 @@ let
     '';
   };
 in
-python.pkgs.buildPythonApplication rec {
+pythonPackages.buildPythonApplication rec {
   format = "setuptools";
   pname = "mediagoblin";
   inherit version src;
@@ -53,15 +59,15 @@ python.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [
     gobject-introspection
-    python3.pkgs.babel
+    pythonPackages.babel
     lndir
   ];
 
-  build-system = with python.pkgs; [
+  build-system = with pythonPackages; [
     setuptools
   ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with pythonPackages; [
     alembic
     babel
     bcrypt
@@ -96,7 +102,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   optional-dependencies =
-    with python.pkgs;
+    with pythonPackages;
     let
       # not really documented in python build system
       gst = with gst_all_1; [
@@ -123,16 +129,16 @@ python.pkgs.buildPythonApplication rec {
   '';
 
   postInstall = ''
-    lndir -silent ${extlib}/node_modules $out/${python.sitePackages}/mediagoblin/static/extlib/
+    lndir -silent ${extlib}/node_modules $out/${sitePackages}/mediagoblin/static/extlib/
 
-    ln -rs $out/${python.sitePackages}/mediagoblin/static/extlib/jquery/dist/jquery.js $out/${python.sitePackages}/mediagoblin/static/js/extlib/jquery.js
-    ln -rs $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.css $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.css
-    ln -rs $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.js $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.js
-    ln -rs $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/dist/images/ $out/${python.sitePackages}/mediagoblin/static/extlib/leaflet/
+    ln -rs $out/${sitePackages}/mediagoblin/static/extlib/jquery/dist/jquery.js $out/${sitePackages}/mediagoblin/static/js/extlib/jquery.js
+    ln -rs $out/${sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.css $out/${sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.css
+    ln -rs $out/${sitePackages}/mediagoblin/static/extlib/leaflet/dist/leaflet.js $out/${sitePackages}/mediagoblin/static/extlib/leaflet/leaflet.js
+    ln -rs $out/${sitePackages}/mediagoblin/static/extlib/leaflet/dist/images/ $out/${sitePackages}/mediagoblin/static/extlib/leaflet/
   '';
 
   nativeCheckInputs =
-    with python.pkgs;
+    with pythonPackages;
     [
       pytest-forked
       pytest-xdist
@@ -146,7 +152,7 @@ python.pkgs.buildPythonApplication rec {
   pythonImportsCheck = [ "mediagoblin" ];
 
   passthru = {
-    inherit extlib python;
+    inherit extlib pythonPackages;
   };
 
   meta = {
