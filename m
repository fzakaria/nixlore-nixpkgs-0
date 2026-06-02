From: "Diogo Correia" <dv_correia@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.docling-parse: 5.0.0 -> 6.2.0
Date: Tue, 02 Jun 2026 14:10:39 +0000
Message-ID: <527148.patch.6a0500ef9c0b@nixpkgs.nixlore.dev>
In-Reply-To: <527148@nixpkgs.nixlore.dev>
References: <527148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527148/commits/6a0500ef9c0bab51a05fb8bc711d5cc0720f91a5
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-parse/default.nix  | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 0cfb2b047488..8b35cfa4a414 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -13,24 +13,26 @@
   libjpeg,
   qpdf,
   loguru-cpp,
+  openjpeg,
+  lcms2,
+  blend2d,
   # python dependencies
   tabulate,
   pillow,
   pydantic,
   docling-core,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "docling-parse";
-  version = "5.0.0";
+  version = "6.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-parse";
     tag = "v${version}";
-    hash = "sha256-qxD3ryU1jXf8Gm5/IiG2NTOnRgA6HADPfgBj6Kn+Pj4=";
+    hash = "sha256-f6PoA+N/Idu9ImpdiZ0STQft7U+UyKNVcRbizDHXag0=";
   };
 
   postPatch = ''
@@ -62,6 +64,9 @@ buildPythonPackage rec {
     qpdf
     utf8cpp
     zlib
+    openjpeg
+    lcms2
+    blend2d
   ];
 
   env.USE_SYSTEM_DEPS = true;
@@ -92,18 +97,15 @@ buildPythonPackage rec {
     "docling_parse"
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  # The tests download a dataset from the Hugging Face at pytest session
+  # start (tests/conftest.py), which is not possible in the sandbox.
+  doCheck = false;
 
   meta = {
-    changelog = "https://github.com/DS4SD/docling-parse/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/docling-project/docling-parse/blob/${src.tag}/CHANGELOG.md";
     description = "Simple package to extract text with coordinates from programmatic PDFs";
-    homepage = "https://github.com/DS4SD/docling-parse";
+    homepage = "https://github.com/docling-project/docling-parse";
     license = lib.licenses.mit;
     maintainers = [ ];
-    # error: no matching conversion for functional-style cast from 'bool' to 'nlohmann::basic_json<>'
-    # See https://github.com/docling-project/docling-parse/issues/172 for context
-    broken = true;
   };
 }
