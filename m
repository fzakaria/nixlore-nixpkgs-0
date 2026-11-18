From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.panel: 1.9.4 -> 1.10.0
Date: Wed, 18 Nov 2026 04:25:31 +0000
Message-ID: <589750.patch.980ba42c01d7@nixpkgs.nixlore.dev>
In-Reply-To: <589750@nixpkgs.nixlore.dev>
References: <589750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589750/commits/980ba42c01d7e59c55f6a3b23550385cd02a1b76
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panel/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index 622c9d99df47..58fd8b5dbbf4 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -9,6 +9,8 @@
   markdown-it-py,
   mdit-py-plugins,
   narwhals,
+  nh3,
+  packaging,
   pandas,
   param,
   pyviz-comms,
@@ -21,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "panel";
-  version = "1.9.4";
+  version = "1.10.0";
 
   format = "wheel";
 
@@ -31,13 +33,11 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit pname version;
     format = "wheel";
-    hash = "sha256-yJxMHnKCl9rwYo6lBw+w2orXd4HioxQtMCR5U3wd5qQ=";
+    hash = "sha256-Fcnyu1hWep42oiOWyzh3bfd+sMxSzZqZzrt4QksDY8A=";
     dist = "py3";
     python = "py3";
   };
 
-  pythonRelaxDeps = [ "bokeh" ];
-
   propagatedBuildInputs = [
     bleach
     bokeh
@@ -46,6 +46,8 @@ buildPythonPackage rec {
     markdown-it-py
     mdit-py-plugins
     narwhals
+    nh3
+    packaging
     pandas
     param
     pyct
@@ -56,6 +58,9 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  # panel-material-ui depends on panel
+  pythonRemoveDeps = [ "panel-material-ui" ];
+
   pythonImportsCheck = [ "panel" ];
 
   # infinite recursion in test dependencies (hvplot)
