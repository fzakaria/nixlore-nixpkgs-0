From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.docling-parse: 5.0.0 -> 7.8.1
Date: Tue, 04 Aug 2026 09:36:29 +0000
Message-ID: <549079.patch.c3fc5b56ba88@nixpkgs.nixlore.dev>
In-Reply-To: <549079@nixpkgs.nixlore.dev>
References: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079/commits/c3fc5b56ba88e44cb02f635785ccc5571a5d188a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/docling-project/docling-parse/compare/v5.0.0...v7.8.1

Changelog: https://github.com/DS4SD/docling-parse/blob/v7.8.1/CHANGELOG.md
---
 .../python-modules/docling-parse/default.nix  | 100 +++++++++---------
 1 file changed, 51 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 0cfb2b047488..549b155ff045 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -2,108 +2,110 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   cmake,
+  pybind11,
+  setuptools,
+
+  # nativeBuildInputs
   pkg-config,
+
+  # buildInputs
+  blend2d,
   cxxopts,
-  setuptools,
-  pybind11,
-  zlib,
-  nlohmann_json,
-  utf8cpp,
+  freetype,
+  lcms2,
   libjpeg,
-  qpdf,
   loguru-cpp,
-  # python dependencies
-  tabulate,
+  nlohmann_json,
+  openjpeg,
+  qpdf,
+  utf8cpp,
+  zlib,
+
+  # dependencies
+  docling-core,
   pillow,
   pydantic,
-  docling-core,
-  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "docling-parse";
-  version = "5.0.0";
+  version = "7.8.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-parse";
-    tag = "v${version}";
-    hash = "sha256-qxD3ryU1jXf8Gm5/IiG2NTOnRgA6HADPfgBj6Kn+Pj4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WTXWIJWwxfBdPnoCvo1sq7o9itG/MUX3FNz1GGtvaVo=";
   };
 
+  # cibuildwheel and delocate are listed as build-system dependencies but are only used in CI to
+  # build wheels.
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail \
-        '"cmake>=3.27.0,<4.0.0"' \
-        '"cmake>=3.27.0"'
+        "cmake>=3.27.0,<4.0.0" \
+        "cmake>=3.27.0" \
+      --replace-fail \
+        "\"cibuildwheel>=2.19.2,<4.0.0; python_version >= '3.11'\"," \
+        "" \
+      --replace-fail \
+        '"delocate>=0.11.0,<1.0.0",' \
+        ""
   '';
 
   dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
-    cmake
     pkg-config
   ];
 
   build-system = [
+    cmake
+    pybind11
     setuptools
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev utf8cpp}/include/utf8cpp";
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${lib.getDev utf8cpp}/include/utf8cpp";
+    USE_SYSTEM_DEPS = "ON";
+  };
 
   buildInputs = [
-    pybind11
+    blend2d
     cxxopts
+    freetype
+    lcms2
     libjpeg
     loguru-cpp
     nlohmann_json
+    openjpeg
     qpdf
     utf8cpp
     zlib
   ];
 
-  env.USE_SYSTEM_DEPS = true;
-
-  cmakeFlags = [
-    "-DUSE_SYSTEM_DEPS=True"
-  ];
-
   dependencies = [
-    tabulate
+    docling-core
     pillow
     pydantic
-    docling-core
   ];
 
-  pythonRelaxDeps = [
-    "pydantic"
-    "pillow"
-  ];
+  pythonImportsCheck = [ "docling_parse" ];
 
-  # Listed as runtime dependencies but only used in CI to build wheels
-  preBuild = ''
-    sed -i '/cibuildwheel/d' pyproject.toml
-    sed -i '/delocate/d' pyproject.toml
-  '';
-
-  pythonImportsCheck = [
-    "docling_parse"
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  # The whole test suite requires the test corpus, which `tests/conftest.py` unconditionally
+  # downloads from HuggingFace in `pytest_sessionstart`.
+  doCheck = false;
 
   meta = {
-    changelog = "https://github.com/DS4SD/docling-parse/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/DS4SD/docling-parse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Simple package to extract text with coordinates from programmatic PDFs";
     homepage = "https://github.com/DS4SD/docling-parse";
     license = lib.licenses.mit;
     maintainers = [ ];
-    # error: no matching conversion for functional-style cast from 'bool' to 'nlohmann::basic_json<>'
-    # See https://github.com/docling-project/docling-parse/issues/172 for context
-    broken = true;
   };
-}
+})
