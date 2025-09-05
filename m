From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-mcp: init at 1.2.0
Date: Fri, 05 Sep 2025 06:57:25 +0000
Message-ID: <440342.patch.178370d2ef6d@nixpkgs.nixlore.dev>
In-Reply-To: <440342@nixpkgs.nixlore.dev>
References: <440342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440342/commits/178370d2ef6dd9bbddf82302ed3f6a96f95c5dbe
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-mcp/default.nix    | 80 ++++++++++++++++++
 .../python-modules/docling-serve/default.nix  |  2 +
 .../python-modules/mellea/default.nix         | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 4 files changed, 169 insertions(+)
 create mode 100644 pkgs/development/python-modules/docling-mcp/default.nix
 create mode 100644 pkgs/development/python-modules/mellea/default.nix

diff --git a/pkgs/development/python-modules/docling-mcp/default.nix b/pkgs/development/python-modules/docling-mcp/default.nix
new file mode 100644
index 000000000000..4d79d3edf362
--- /dev/null
+++ b/pkgs/development/python-modules/docling-mcp/default.nix
@@ -0,0 +1,80 @@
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
+  httpx,
+  mcp,
+  mellea,
+  pydantic,
+  pydantic-settings,
+  python-dotenv,
+
+  # tests
+  pytestCheckHook,
+  pytest-asyncio,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "docling-mcp";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "docling-project";
+    repo = "docling-mcp";
+    tag = "v${version}";
+    hash = "sha256-ktJ5K+1Qb7/lUHPkmv2FMnSe6PiIQ1BvWj5qIG8xfdE=";
+  };
+
+  build-system = [
+    hatchling
+    poetry-core
+  ];
+
+  dependencies = [
+    docling
+    httpx
+    (mcp.overridePythonAttrs (old: {
+      dependencies = old.dependencies ++ old.optional-dependencies.cli;
+    }))
+    mellea
+    pydantic
+    pydantic-settings
+    python-dotenv
+  ];
+
+  pythonImportsCheck = [
+    "docling"
+    "docling_mcp"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # error: mcp.shared.exceptions.McpError: Connection closed
+    "test_convert_directory_files_into_docling_document"
+    "test_list_tools"
+    "test_get_tools"
+    "test_call_tool"
+  ];
+
+  meta = {
+    changelog = "https://github.com/docling-project/docling-mcp/blob/${src.tag}/CHANGELOG.md";
+    description = "Making docling agentic through MCP";
+    homepage = "https://github.com/docling-project/docling-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ codgician ];
+  };
+}
diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index 6d1074cfff11..bf3ebf1827c0 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -7,6 +7,7 @@
   # python dependencies
   docling,
   docling-jobkit,
+  docling-mcp,
   fastapi,
   httpx,
   pydantic-settings,
@@ -57,6 +58,7 @@ buildPythonPackage rec {
   dependencies = [
     docling
     (docling-jobkit.override { inherit withTesserocr withRapidocr; })
+    docling-mcp
     fastapi
     httpx
     pydantic-settings
diff --git a/pkgs/development/python-modules/mellea/default.nix b/pkgs/development/python-modules/mellea/default.nix
new file mode 100644
index 000000000000..507abebf73be
--- /dev/null
+++ b/pkgs/development/python-modules/mellea/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  pdm-backend,
+
+  # dependencies
+  pydantic,
+  openai,
+  jinja2,
+  json5,
+  ollama,
+  ansicolors,
+  requests,
+  uvicorn,
+  fastapi,
+  types-requests,
+  types-tqdm,
+  typer,
+  click,
+  mistletoe,
+  huggingface-hub,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mellea";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "generative-computing";
+    repo = "mellea";
+    tag = version;
+    hash = "sha256-ruH2JJMkBQcPusfN3eH5+nKjRvzGOXUqQMRORaUyb/U=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  dependencies = [
+    pydantic
+    openai
+    jinja2
+    json5
+    ollama
+    ansicolors
+    requests
+    uvicorn
+    fastapi
+    types-requests
+    types-tqdm
+    typer
+    click
+    mistletoe
+    huggingface-hub
+  ];
+
+  pythonImportsCheck = [
+    "mellea"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Skip running tests because they require all optional dependencies,
+  # many of which are not available in nixpkgs yet.
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/generative-computing/mellea/blob/${src.tag}/CHANGELOG.md";
+    description = "A library for writing generative programs";
+    homepage = "https://github.com/generative-computing/mellea";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ codgician ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd9d3daaa483..89a86de666db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4266,6 +4266,8 @@ self: super: with self; {
 
   docling-jobkit = callPackage ../development/python-modules/docling-jobkit { };
 
+  docling-mcp = callPackage ../development/python-modules/docling-mcp { };
+
   docling-parse = callPackage ../development/python-modules/docling-parse {
     loguru-cpp = pkgs.loguru;
   };
@@ -9141,6 +9143,8 @@ self: super: with self; {
 
   meld3 = callPackage ../development/python-modules/meld3 { };
 
+  mellea = callPackage ../development/python-modules/mellea { };
+
   melnor-bluetooth = callPackage ../development/python-modules/melnor-bluetooth { };
 
   memestra = callPackage ../development/python-modules/memestra { };
