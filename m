From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.myst-parser: fix build
Date: Tue, 06 Jan 2026 09:56:10 +0000
Message-ID: <477399.patch.21477a04d0d8@nixpkgs.nixlore.dev>
In-Reply-To: <477399@nixpkgs.nixlore.dev>
References: <477399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477399/commits/21477a04d0d8352b7b06b8f6407aacd941283623
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myst-parser/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
index bd992cb1713c..238aa69094d4 100644
--- a/pkgs/development/python-modules/myst-parser/default.nix
+++ b/pkgs/development/python-modules/myst-parser/default.nix
@@ -34,6 +34,9 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  pythonRelaxDeps = [
+    "markdown-it-py"
+  ];
   dependencies = [
     docutils
     jinja2
@@ -62,12 +65,11 @@ buildPythonPackage rec {
     "test_extended_syntaxes"
     "test_fieldlist_extension"
     "test_includes"
+    "test_commonmark"
   ];
 
   pythonImportsCheck = [ "myst_parser" ];
 
-  pythonRelaxDeps = [ "docutils" ];
-
   meta = {
     description = "Sphinx and Docutils extension to parse MyST";
     homepage = "https://myst-parser.readthedocs.io/";
