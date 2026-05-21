From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dot2tex: migrate to pyproject
Date: Thu, 21 May 2026 22:29:03 +0000
Message-ID: <522814.patch.58cfed4561b7@nixpkgs.nixlore.dev>
In-Reply-To: <522814@nixpkgs.nixlore.dev>
References: <522814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522814/commits/58cfed4561b78125cbd6afb640de5d0ce751cc4e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dot2tex/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dot2tex/default.nix b/pkgs/development/python-modules/dot2tex/default.nix
index 90856b858521..47187119c0e4 100644
--- a/pkgs/development/python-modules/dot2tex/default.nix
+++ b/pkgs/development/python-modules/dot2tex/default.nix
@@ -5,6 +5,7 @@
   replaceVars,
   pyparsing,
   graphviz,
+  setuptools,
   pytestCheckHook,
   texliveSmall,
 }:
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "dot2tex";
   version = "2.11.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -29,7 +30,9 @@ buildPythonPackage rec {
     ./remove-duplicate-script.patch
   ];
 
-  propagatedBuildInputs = [ pyparsing ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyparsing ];
 
   nativeCheckInputs = [
     pytestCheckHook
