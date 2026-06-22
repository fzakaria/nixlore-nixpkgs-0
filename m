From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xmldiff: 2.7.0 -> 3.0
Date: Mon, 22 Jun 2026 08:20:49 +0000
Message-ID: <534177.patch.e66aaa55c5df@nixpkgs.nixlore.dev>
In-Reply-To: <534177@nixpkgs.nixlore.dev>
References: <534177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534177/commits/e66aaa55c5dfae759d2e96036d7608c50086a5ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Shoobx/xmldiff/blob/master/CHANGES.rst

* Previously disabled test fixed in https://github.com/Shoobx/xmldiff/pull/140 (test_main.py)
* Runtime setuptools dependency removed in https://github.com/Shoobx/xmldiff/pull/136
---
 .../python-modules/xmldiff/default.nix        | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/xmldiff/default.nix b/pkgs/development/python-modules/xmldiff/default.nix
index 2dd2eb288806..8e9d8f61c1fb 100644
--- a/pkgs/development/python-modules/xmldiff/default.nix
+++ b/pkgs/development/python-modules/xmldiff/default.nix
@@ -7,30 +7,22 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xmldiff";
-  version = "2.7.0";
+  version = "3.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-wJELH4ADZt1+xikj5dBuiwahvZEgVpocJ/TyRGucaKI=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-OA7E0FzvM/W3Bs94mrzISNJ3MNZ+AtwLTxEH4Wzpqq0=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    lxml
-    setuptools
-  ];
+  dependencies = [ lxml ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    # lxml 6.0 compat issue
-    "test_api_diff_texts"
-  ];
-
   pythonImportsCheck = [ "xmldiff" ];
 
   meta = {
@@ -40,4 +32,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sfrijters ];
   };
-}
+})
