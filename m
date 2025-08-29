From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-hoverxref: 1.3.0 -> 1.5.0
Date: Fri, 29 Aug 2025 22:07:37 +0000
Message-ID: <438402.patch.a5c0180ff5c9@nixpkgs.nixlore.dev>
In-Reply-To: <438402@nixpkgs.nixlore.dev>
References: <438402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438402/commits/a5c0180ff5c93259bc6a4b5e9af5811d3cf921a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-hoverxref/default.nix              | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-hoverxref/default.nix b/pkgs/development/python-modules/sphinx-hoverxref/default.nix
index af5f7ad7facc..a476099165d4 100644
--- a/pkgs/development/python-modules/sphinx-hoverxref/default.nix
+++ b/pkgs/development/python-modules/sphinx-hoverxref/default.nix
@@ -20,8 +20,9 @@
 
 buildPythonPackage rec {
   pname = "sphinx-hoverxref";
-  version = "1.3.0";
-  format = "pyproject";
+  version = "1.5.0";
+  pyproject = true;
+
   outputs = [
     "out"
     "doc"
@@ -31,35 +32,37 @@ buildPythonPackage rec {
     owner = "readthedocs";
     repo = "sphinx-hoverxref";
     rev = version;
-    hash = "sha256-DJ+mHu9IeEYEyf/SD+nDNtWpTf6z7tQzG0ogaECDpkU=";
+    hash = "sha256-JHNJGUkO/HXnnnROYBd1pAcoAEYo6b7eK4tyC+ujc+A=";
   };
 
   postPatch = ''
     substituteInPlace docs/conf.py --replace-fail "sphinx-prompt" "sphinx_prompt"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     flit-core
+  ];
 
+  nativeBuildInputs = [
     sphinxHook
-    sphinx-notfound-page
-    sphinx-prompt
+    sphinx-autoapi
     sphinx-rtd-theme
     sphinx-tabs
+    sphinx-prompt
     sphinx-version-warning
-    sphinx-autoapi
+    sphinx-notfound-page
     sphinxcontrib-bibtex
     sphinxemoji
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     sphinx
     sphinxcontrib-jquery
   ];
 
   pythonImportsCheck = [ "hoverxref" ];
 
-  meta = with lib; {
+  meta = {
     description = "Sphinx extension for creating tooltips on the cross references of the documentation";
     longDescription = ''
       sphinx-hoverxref is a Sphinx extension to show a floating window
@@ -70,7 +73,7 @@ buildPythonPackage rec {
       in there.
     '';
     homepage = "https://github.com/readthedocs/sphinx-hoverxref";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kaction ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaction ];
   };
 }
