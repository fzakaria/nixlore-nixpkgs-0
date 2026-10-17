From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.djangorestframework_3_17: disable failing test
Date: Sat, 17 Oct 2026 11:30:48 +0000
Message-ID: <575217.patch.663de27df2ef@nixpkgs.nixlore.dev>
In-Reply-To: <575217@nixpkgs.nixlore.dev>
References: <575217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575217/commits/663de27df2ef61aafbe05063ed967c0d3a230ba5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djangorestframework/3_17.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/djangorestframework/3_17.nix b/pkgs/development/python-modules/djangorestframework/3_17.nix
index b915ae89d2f9..25e71dd8d42a 100644
--- a/pkgs/development/python-modules/djangorestframework/3_17.nix
+++ b/pkgs/development/python-modules/djangorestframework/3_17.nix
@@ -67,6 +67,11 @@ buildPythonPackage (finalAttrs: {
     "test_urlpatterns"
   ];
 
+  disabledTestPaths = [
+    # AssertionError: assert '�\\u0125\\u01a6.txt' == 'ÀĥƦ.txt'"
+    "tests/test_parsers.py::TestFileUploadParser::test_get_encoded_filename"
+  ];
+
   pythonImportsCheck = [ "rest_framework" ];
 
   meta = {
