From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymupdf: 1.26.4 -> 1.26.5
Date: Thu, 23 Oct 2025 13:35:52 +0000
Message-ID: <454901.patch.0a198ad869ea@nixpkgs.nixlore.dev>
In-Reply-To: <454901@nixpkgs.nixlore.dev>
References: <454901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454901/commits/0a198ad869ead0a36616cec482e365cf83ac0105
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymupdf/default.nix        | 25 +++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 1ecf81796a86..2a76a7bcba37 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -45,7 +45,7 @@ let
 in
 buildPythonPackage rec {
   pname = "pymupdf";
-  version = "1.26.4";
+  version = "1.26.5";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     owner = "pymupdf";
     repo = "PyMuPDF";
     tag = version;
-    hash = "sha256-bzyScV7vznuBQNP8nTjHL2exIs/rVmJBH+soyuAwIGI=";
+    hash = "sha256-8TdUuVJNd8bL4/NP/L+pBCEujrHT1pHqXji4cV+0CXs=";
   };
 
   # swig is not wrapped as Python package
@@ -89,8 +89,21 @@ buildPythonPackage rec {
     # provide MuPDF paths
     PYMUPDF_MUPDF_LIB = "${mupdf-cxx-lib}/lib";
     PYMUPDF_MUPDF_INCLUDE = "${mupdf-cxx-dev}/include";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Ensure the build system links with the C++ compiler wrapper instead of cctools ld.
+    LD = "clang++";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    # Reduce optimisation level to keep g++ memory usage manageable in CI/docker.
+    CFLAGS = "-O1 -g0";
+    CXXFLAGS = "-O1 -g0";
   };
 
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export LD=clang++
+  '';
+
   # TODO: manually add mupdf rpath until upstream fixes it
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     for lib in */*.so $out/${python.sitePackages}/*/*.so; do
@@ -125,11 +138,19 @@ buildPythonPackage rec {
     "test_4533"
     # Not a git repository, so git ls-files fails
     "test_open2"
+    # Relies on network/pip calls when using system MuPDF
+    "test_4702"
+    # Depends on bundled fonts and returns differing text extraction results
+    "test_3594"
+    "test_3705"
+    "test_4546"
   ];
 
   disabledTestPaths = [
     # mad about markdown table formatting
     "tests/test_tables.py::test_markdown"
+    # Extracted text differs when using system MuPDF build
+    "tests/test_tables.py::test_2979"
   ];
 
   pythonImportsCheck = [
