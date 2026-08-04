From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.docling: 2.69.1 -> 2.118.0
Date: Tue, 04 Aug 2026 09:36:28 +0000
Message-ID: <549079.patch.8a38365f9291@nixpkgs.nixlore.dev>
In-Reply-To: <549079@nixpkgs.nixlore.dev>
References: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079/commits/8a38365f9291d7d5bd4a36f37bc7f43ede071f2d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/docling-project/docling/compare/v2.69.1...v2.118.0

Changelog: https://github.com/DS4SD/docling/blob/v2.118.0/CHANGELOG.md
---
 .../python-modules/docling/default.nix        | 178 ++----------------
 1 file changed, 19 insertions(+), 159 deletions(-)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index d58e3a9198a0..e53352e7e101 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -1,187 +1,47 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  docling-slim,
 
   # build system
-  poetry-core,
-
-  # dependencies
-  accelerate,
-  beautifulsoup4,
-  certifi,
-  docling-core,
-  docling-ibm-models,
-  docling-parse,
-  easyocr,
-  filetype,
-  huggingface-hub,
-  lxml,
-  marko,
-  # ocrmac # not yet packaged
-  onnxruntime,
-  openpyxl,
-  pandas,
-  pillow,
-  pluggy,
-  pydantic,
-  pydantic-settings,
-  pylatexenc,
-  pypdfium2,
-  python-docx,
-  python-pptx,
-  rapidocr,
-  requests,
-  rtree,
-  scipy,
-  tesserocr,
-  tqdm,
-  transformers,
-  typer,
-
-  # optional dependencies
-  # mkdocs-click # not yet packaged
-  mkdocs-jupyter,
-  mkdocs-material,
-  mkdocstrings,
+  hatchling,
 
   # tests
-  pytestCheckHook,
-  writableTmpDirAsHomeHook,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "docling";
-  version = "2.69.1";
+  inherit (docling-slim) version src;
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "docling-project";
-    repo = "docling";
-    tag = "v${version}";
-    hash = "sha256-r7jAah/tqLylPyyzrK0NW2ok66NVdb/V/YLV95McGC4=";
-  };
+  sourceRoot = "${finalAttrs.src.name}/packages/docling";
 
   build-system = [
-    poetry-core
+    hatchling
   ];
 
+  # Meta-package: it ships no Python module of its own, only the console scripts. `docling` itself
+  # is provided by docling-slim, which upstream pulls in with the `standard` extra.
   dependencies = [
-    accelerate
-    beautifulsoup4
-    certifi
-    docling-core
-    docling-ibm-models
-    docling-parse
-    easyocr
-    filetype
-    huggingface-hub
-    lxml
-    marko
-    # ocrmac # not yet packaged
-    onnxruntime
-    openpyxl
-    pandas
-    pillow
-    pluggy
-    pydantic
-    pydantic-settings
-    pylatexenc
-    pypdfium2
-    python-docx
-    python-pptx
-    rapidocr
-    requests
-    rtree
-    scipy
-    tesserocr
-    tqdm
-    transformers
-    typer
-  ];
-
-  pythonRelaxDeps = [
-    "lxml"
-    "pypdfium2"
-    "pillow"
-  ];
-
-  optional-dependencies = {
-    ocrmac = [
-      # ocrmac # not yet packaged
-    ];
-    rapidocr = [
-      onnxruntime
-      rapidocr
-    ];
-    tesserocr = [
-      tesserocr
-    ];
+    docling-slim
+  ]
+  ++ docling-slim.optional-dependencies.standard;
 
-    docs = [
-      # mkdocs-click # not yet packaged
-      mkdocs-jupyter
-      mkdocs-material
-      mkdocstrings
-      # griffle-pydantic
-    ];
-  };
+  pythonImportsCheck = [ "docling" ];
 
+  # No python tests in this subpackage, they all live in docling-slim
   nativeCheckInputs = [
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  pythonImportsCheck = [
-    "docling"
-  ];
-
-  disabledTests = [
-    "test_e2e_pdfs_conversions" # AssertionError: ## TableFormer: Table Structure Understanding with Transf
-    "test_e2e_conversions" # RuntimeError: Tesseract is not available
-
-    # AssertionError
-    # assert doc.export_to_markdown() == pair[1], f"Error in case {idx}"
-    "test_ordered_lists"
-
-    # AssertionError: export to md
-    "test_e2e_html_conversions"
-
-    # AssertionError: assert 'Unordered li...d code block:' == 'Unordered li...d code block:'
-    "test_convert_valid"
-
-    # AssertionError: Markdown file mismatch against groundtruth pftaps057006474.md
-    "test_patent_groundtruth"
-
-    # huggingface_hub.errors.LocalEntryNotFoundError: An error happened
-    "test_cli_convert"
-    "test_code_and_formula_conversion"
-    "test_picture_classifier"
-    "test_convert_path"
-    "test_convert_stream"
-    "test_compare_legacy_output"
-    "test_ocr_coverage_threshold"
-    "test_formula_conversion_with_page_range"
-
-    # requires network access
-    "test_page_range"
-    "test_parser_backends"
-    "test_confidence"
-    "test_e2e_webp_conversions"
-    "test_asr_pipeline_conversion"
-    "test_threaded_pipeline"
-    "test_pipeline_comparison"
-
-    # AssertionError: pred_itxt==true_itxt
-    "test_e2e_valid_csv_conversions"
+    versionCheckHook
   ];
 
   meta = {
-    description = "Get your documents ready for gen AI";
+    description = "SDK and CLI for parsing PDF, DOCX, HTML, and more, to a unified document representation for powering downstream workflows such as gen AI applications";
     homepage = "https://github.com/DS4SD/docling";
-    changelog = "https://github.com/DS4SD/docling/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/DS4SD/docling/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
     mainProgram = "docling";
   };
-}
+})
