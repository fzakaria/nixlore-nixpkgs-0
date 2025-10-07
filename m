From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.arelle: 2.30.25 -> 2.37.61
Date: Tue, 07 Oct 2025 19:48:24 +0000
Message-ID: <449625.patch.f814829c310f@nixpkgs.nixlore.dev>
In-Reply-To: <449625@nixpkgs.nixlore.dev>
References: <449625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449625/commits/f814829c310fdddb4d0a65f1cd53524367d3dc35
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arelle/default.nix         | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 36429cc7fd47..032d6b02b31e 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -1,25 +1,30 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchFromGitHub,
 
   setuptools,
   setuptools-scm,
 
+  bottle,
   certifi,
   filelock,
   isodate,
+  jsonschema,
   lxml,
   numpy,
   openpyxl,
+  pillow,
   pyparsing,
   python-dateutil,
   regex,
+  truststore,
+  typing-extensions,
 
   gui ? true,
   tkinter,
 
+  aniso8601,
   pycryptodome,
   pg8000,
   pymysql,
@@ -45,16 +50,14 @@
 
 buildPythonPackage rec {
   pname = "arelle${lib.optionalString (!gui) "-headless"}";
-  version = "2.30.25";
+  version = "2.37.61";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.13"; # Note: when updating, check if this is still needed
-
   src = fetchFromGitHub {
     owner = "Arelle";
     repo = "Arelle";
     tag = version;
-    hash = "sha256-xzTrFie97HDIqPZ4nzCh+0p/w0bTK12cS0FSsuIi7tY=";
+    hash = "sha256-xz3sDAgE1Qpml8V+2y+q/tTda6uGZuMnNSEGdIjLlzI=";
   };
 
   outputs = [
@@ -64,7 +67,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml --replace-fail \
-        'requires = ["setuptools~=73.0", "wheel~=0.44", "setuptools_scm[toml]~=8.1"]' \
+        'requires = ["setuptools>=80.9,<81", "wheel>=0.45,<1", "setuptools_scm[toml]>=9.2,<10"]' \
         'requires = ["setuptools", "wheel", "setuptools_scm[toml]"]'
   '';
 
@@ -74,15 +77,20 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    bottle
     certifi
     filelock
     isodate
+    jsonschema
     lxml
     numpy
     openpyxl
+    pillow
     pyparsing
     python-dateutil
     regex
+    truststore
+    typing-extensions
   ]
   ++ lib.optionals gui [ tkinter ];
 
@@ -105,6 +113,7 @@ buildPythonPackage rec {
       cherrypy
       tornado
     ];
+    xule = [ aniso8601 ];
   };
 
   nativeBuildInputs = [
