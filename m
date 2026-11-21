From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python315Packages.et-xmlfile: disable failing tests
Date: Sat, 21 Nov 2026 22:09:10 +0000
Message-ID: <591501.patch.99a66e0f789c@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/99a66e0f789c6ed6e43255281470a9500e575005
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per my understanding these issues are limited to the test suite and don't
affect the implementation.
---
 .../development/python-modules/et-xmlfile/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/et-xmlfile/default.nix b/pkgs/development/python-modules/et-xmlfile/default.nix
index 122658d96151..2545d591fcd1 100644
--- a/pkgs/development/python-modules/et-xmlfile/default.nix
+++ b/pkgs/development/python-modules/et-xmlfile/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   lxml,
   pytestCheckHook,
+  pythonAtLeast,
   setuptools,
 }:
 
@@ -36,6 +37,16 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # https://foss.heptapod.net/openpyxl/et_xmlfile/-/work_items/10
+  disabledTests = lib.optionals (pythonAtLeast "3.15") [
+    # Unclosed iterparse iterator produces a ResourceWarning
+    "test_iterparse"
+    # Different ValueError message from Element.remove()
+    "test_simpleops"
+    # Different TypeError message from Element()
+    "test_issue14818"
+  ];
+
   pythonImportsCheck = [ "et_xmlfile" ];
 
   meta = {
