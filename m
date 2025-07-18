From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.docling-jobkit: init at 1.1.0
Date: Fri, 18 Jul 2025 14:46:03 +0000
Message-ID: <426406.patch.4f0bc94fcc9d@nixpkgs.nixlore.dev>
In-Reply-To: <426406@nixpkgs.nixlore.dev>
References: <426406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426406/commits/4f0bc94fcc9d219d6a237a2b7b8cdd7e48a82f52
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-jobkit/default.nix | 108 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/development/python-modules/docling-jobkit/default.nix

diff --git a/pkgs/development/python-modules/docling-jobkit/default.nix b/pkgs/development/python-modules/docling-jobkit/default.nix
new file mode 100644
index 000000000000..53ef19db014a
--- /dev/null
+++ b/pkgs/development/python-modules/docling-jobkit/default.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  poetry-core,
+
+  # dependencies
+  docling,
+  pydantic-settings,
+  typer,
+  boto3,
+  pandas,
+  fastparquet,
+  pyarrow,
+  httpx,
+
+  # optional dependencies
+  tesserocr,
+  rapidocr-onnxruntime,
+  onnxruntime,
+  ray,
+
+  # tests
+  pytestCheckHook,
+  pytest-asyncio,
+  writableTmpDirAsHomeHook,
+
+  # options
+  withTesserocr ? false,
+  withRapidocr ? false,
+  withRay ? false,
+}:
+
+buildPythonPackage rec {
+  pname = "docling-jobkit";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "docling-project";
+    repo = "docling-jobkit";
+    tag = "v${version}";
+    hash = "sha256-V+Sc/eEuv0Q3q/wjGpkraD6ZR4Kfhorc3meg7fy0LTA=";
+  };
+
+  build-system = [
+    hatchling
+    poetry-core
+  ];
+
+  dependencies =
+    [
+      docling
+      pydantic-settings
+      typer
+      boto3
+      pandas
+      fastparquet
+      pyarrow
+      httpx
+    ]
+    ++ lib.optionals withTesserocr optional-dependencies.tesserocr
+    ++ lib.optionals withRapidocr optional-dependencies.rapidocr
+    ++ lib.optionals withRay optional-dependencies.ray;
+
+  optional-dependencies = {
+    tesserocr = [ tesserocr ];
+    rapidocr = [
+      rapidocr-onnxruntime
+      onnxruntime
+    ];
+    ray = [ ray ];
+  };
+
+  pythonRelaxDeps = [
+    "boto3"
+    "pyarrow"
+  ];
+
+  pythonImportsCheck = [
+    "docling"
+    "docling_jobkit"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # requires network access
+    "test_convert_url"
+    "test_convert_file"
+    "test_convert_warmup"
+  ];
+
+  meta = {
+    changelog = "https://github.com/docling-project/docling-jobkit/blob/${src.tag}/CHANGELOG.md";
+    description = "Running a distributed job processing documents with Docling";
+    homepage = "https://github.com/docling-project/docling-jobkit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ codgician ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..bd6d682fd308 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4192,6 +4192,8 @@ self: super: with self; {
 
   docling-ibm-models = callPackage ../development/python-modules/docling-ibm-models { };
 
+  docling-jobkit = callPackage ../development/python-modules/docling-jobkit { };
+
   docling-parse = callPackage ../development/python-modules/docling-parse {
     loguru-cpp = pkgs.loguru;
   };
