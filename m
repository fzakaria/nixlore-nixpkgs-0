From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.csvw: 1.11.0 -> 3.7.0
Date: Thu, 22 Jan 2026 23:43:01 +0000
Message-ID: <482851.patch.b1bbfd0e6ee0@nixpkgs.nixlore.dev>
In-Reply-To: <482851@nixpkgs.nixlore.dev>
References: <482851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482851/commits/b1bbfd0e6ee0f61a62b39d3104ab60c32f9a3282
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/csvw/default.nix           | 36 +++++++++++++++----
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
index 8bccfd9f3d85..7872d1b5985e 100644
--- a/pkgs/development/python-modules/csvw/default.nix
+++ b/pkgs/development/python-modules/csvw/default.nix
@@ -3,49 +3,71 @@
   buildPythonPackage,
   fetchFromGitHub,
   attrs,
+  babel,
+  frictionless,
   isodate,
+  jsonschema,
+  language-tags,
   python-dateutil,
+  rdflib,
+  requests,
   rfc3986,
+  termcolor,
   uritemplate,
   pytestCheckHook,
   pytest-cov-stub,
   pytest-mock,
+  requests-mock,
 }:
 
 buildPythonPackage rec {
   pname = "csvw";
-  version = "1.11.0";
+  version = "3.7.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "cldf";
     repo = "csvw";
-    rev = "v${version}";
-    sha256 = "1393xwqawaxsflbq62vks92vv4zch8p6dd1mdvdi7j4vvf0zljkg";
+    tag = "v${version}";
+    hash = "sha256-HftvI4xJy/MX0WTIFNyZqNqIJIlHsWhhURpeQ1XqrT0=";
   };
 
+  postPatch = ''
+    substituteInPlace src/csvw/__main__.py \
+      --replace-fail "'frictionless'" "'${lib.getExe frictionless}'"
+  '';
+
   propagatedBuildInputs = [
     attrs
+    babel
+    frictionless
     isodate
+    jsonschema
     python-dateutil
+    requests
+    rdflib
     rfc3986
     uritemplate
+    termcolor
+    language-tags
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
     pytest-mock
+    requests-mock
   ];
 
   disabledTests = [
     # this test is flaky on darwin because it depends on the resolution of filesystem mtimes
     # https://github.com/cldf/csvw/blob/45584ad63ff3002a9b3a8073607c1847c5cbac58/tests/test_db.py#L257
     "test_write_file_exists"
-    # https://github.com/cldf/csvw/issues/58
-    "test_roundtrip_escapechar"
-    "test_escapequote_escapecharquotechar_final"
-    "test_doubleQuote"
+  ];
+
+  disabledTestPaths = [
+    # Missing manifest-json.jsonld
+    "tests/test_conformance.py"
   ];
 
   pythonImportsCheck = [ "csvw" ];
