From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.flask-babel: switch to pyproject = true, minor cleanup
Date: Sat, 23 Aug 2025 22:48:57 +0000
Message-ID: <436306.patch.ede0a86d3d48@nixpkgs.nixlore.dev>
In-Reply-To: <436306@nixpkgs.nixlore.dev>
References: <436306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436306/commits/ede0a86d3d4825381d157eb5eb46182c50b035c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-babel/default.nix      | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/flask-babel/default.nix b/pkgs/development/python-modules/flask-babel/default.nix
index 68dc96b865c8..558f2937958f 100644
--- a/pkgs/development/python-modules/flask-babel/default.nix
+++ b/pkgs/development/python-modules/flask-babel/default.nix
@@ -25,7 +25,12 @@
 buildPythonPackage rec {
   pname = "flask-babel";
   version = "4.1.0";
-  format = "pyproject";
+  pyproject = true;
+
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   src = fetchFromGitHub {
     owner = "python-babel";
@@ -34,11 +39,6 @@ buildPythonPackage rec {
     hash = "sha256-NcwcMLGabWrjbFZhDU1MVWpqAm0prBlqHfTdLV7EqoI=";
   };
 
-  outputs = [
-    "out"
-    "doc"
-  ];
-
   patches = [
     # Fix list-translations() ordering in tests
     # https://github.com/python-babel/flask-babel/pull/242
@@ -50,11 +50,12 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     furo
-    poetry-core
     sphinxHook
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ poetry-core ];
+
+  dependencies = [
     babel
     flask
     jinja2
