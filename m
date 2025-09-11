From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.docling-jobkit: 1.2.0 -> 1.5.0
Date: Thu, 11 Sep 2025 17:07:04 +0000
Message-ID: <442100.patch.0579b917c9f4@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/0579b917c9f4dd58402d643ab2343243bc74da27
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-jobkit/default.nix | 39 ++++++++-----------
 .../python-modules/docling-serve/default.nix  |  2 +-
 2 files changed, 18 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/docling-jobkit/default.nix b/pkgs/development/python-modules/docling-jobkit/default.nix
index 7cfe20ee9478..fcbbff916315 100644
--- a/pkgs/development/python-modules/docling-jobkit/default.nix
+++ b/pkgs/development/python-modules/docling-jobkit/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -18,32 +19,26 @@
   httpx,
 
   # optional dependencies
-  tesserocr,
-  rapidocr,
-  onnxruntime,
   ray,
+  rq,
+  msgpack,
 
   # tests
   pytestCheckHook,
   pytest-asyncio,
   writableTmpDirAsHomeHook,
-
-  # options
-  withTesserocr ? false,
-  withRapidocr ? false,
-  withRay ? false,
 }:
 
 buildPythonPackage rec {
   pname = "docling-jobkit";
-  version = "1.2.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-jobkit";
     tag = "v${version}";
-    hash = "sha256-bLLcMbN6GNpZ8U5Fhyq/XaHawOFcrFrobY7Jtpdm8Qo=";
+    hash = "sha256-/rFMP5KiWHBsGaA2LVOWP2TkJLVeguIlrmO+JL610hQ=";
   };
 
   build-system = [
@@ -60,18 +55,14 @@ buildPythonPackage rec {
     fastparquet
     pyarrow
     httpx
-  ]
-  ++ lib.optionals withTesserocr optional-dependencies.tesserocr
-  ++ lib.optionals withRapidocr optional-dependencies.rapidocr
-  ++ lib.optionals withRay optional-dependencies.ray;
+  ];
 
   optional-dependencies = {
-    tesserocr = [ tesserocr ];
-    rapidocr = [
-      rapidocr
-      onnxruntime
-    ];
     ray = [ ray ];
+    rq = [
+      rq
+      msgpack
+    ];
   };
 
   pythonRelaxDeps = [
@@ -89,14 +80,18 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-asyncio
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ optional-dependencies.rq;
 
   disabledTests = [
     # requires network access
-    "test_convert_url"
+    "test_chunk_file"
     "test_convert_file"
     "test_convert_warmup"
-
+    "test_convert_url"
+    "test_replicated_convert"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Flaky due to comparison with magic object
     # https://github.com/docling-project/docling-jobkit/issues/45
     "test_options_validator"
diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index bf3ebf1827c0..2867fb5c319a 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -57,7 +57,7 @@ buildPythonPackage rec {
 
   dependencies = [
     docling
-    (docling-jobkit.override { inherit withTesserocr withRapidocr; })
+    docling-jobkit
     docling-mcp
     fastapi
     httpx
