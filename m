From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mellea: init at 0.0.3
Date: Tue, 09 Sep 2025 02:46:36 +0000
Message-ID: <441366.patch.42de527d7d1b@nixpkgs.nixlore.dev>
In-Reply-To: <441366@nixpkgs.nixlore.dev>
References: <441366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441366/commits/42de527d7d1b1ea84c155dcbaa74a615dc11db7d
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-mcp/default.nix    | 10 +--
 .../python-modules/mellea/default.nix         | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 89 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/mellea/default.nix

diff --git a/pkgs/development/python-modules/docling-mcp/default.nix b/pkgs/development/python-modules/docling-mcp/default.nix
index 58801822260f..d6b740cfb9f1 100644
--- a/pkgs/development/python-modules/docling-mcp/default.nix
+++ b/pkgs/development/python-modules/docling-mcp/default.nix
@@ -17,6 +17,7 @@
   llama-index,
   llama-stack-client,
   mcp,
+  mellea,
   ollama,
   pydantic-settings,
   pydantic,
@@ -40,21 +41,18 @@ buildPythonPackage rec {
     hash = "sha256-ktJ5K+1Qb7/lUHPkmv2FMnSe6PiIQ1BvWj5qIG8xfdE=";
   };
 
-  pythonRemoveDeps = [
-    # Disabled due to circular dependency
-    "mellea"
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
     docling
     httpx
     mcp
+    mellea
     pydantic
     pydantic-settings
     python-dotenv
-  ];
+  ]
+  ++ mcp.optional-dependencies.cli;
 
   optional-dependencies = {
     llama-index-rag = [
diff --git a/pkgs/development/python-modules/mellea/default.nix b/pkgs/development/python-modules/mellea/default.nix
new file mode 100644
index 000000000000..33a60cb59bdb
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
+    description = "Library for writing generative programs";
+    homepage = "https://github.com/generative-computing/mellea";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ codgician ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81523a7049d6..d8a2e302d3b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9163,6 +9163,8 @@ self: super: with self; {
 
   meld3 = callPackage ../development/python-modules/meld3 { };
 
+  mellea = callPackage ../development/python-modules/mellea { };
+
   melnor-bluetooth = callPackage ../development/python-modules/melnor-bluetooth { };
 
   memestra = callPackage ../development/python-modules/memestra { };
