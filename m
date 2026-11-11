From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] python3Packages.llm-openai-decisions: init at 0.1
Date: Wed, 11 Nov 2026 00:14:24 +0000
Message-ID: <586490.patch.3cd5618d9467@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/3cd5618d9467ca03b2fb3a37c9ac6f198ac37997
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llm-openai-decisions/default.nix          | 54 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-openai-decisions/default.nix

diff --git a/pkgs/development/python-modules/llm-openai-decisions/default.nix b/pkgs/development/python-modules/llm-openai-decisions/default.nix
new file mode 100644
index 000000000000..4a4de9eaeff5
--- /dev/null
+++ b/pkgs/development/python-modules/llm-openai-decisions/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  httpx2,
+  httpx2-pytest,
+  llm,
+  llm-openai-decisions,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-openai-decisions";
+  version = "0.1";
+  pyproject = true;
+
+  # The 0.1 release has no matching tag upstream; the sdist includes the tests.
+  src = fetchPypi {
+    pname = "llm_openai_decisions";
+    inherit (finalAttrs) version;
+    hash = "sha256-3/tf8OCuPUUfWk4OPhEkgn2szNGMd3Z11y/GGhiic54=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    httpx2
+    llm
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    httpx2-pytest
+    pytest-asyncio
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_openai_decisions" ];
+
+  passthru.tests = llm.mkPluginTest llm-openai-decisions;
+
+  meta = {
+    description = "LLM plugin for the OpenAI Decisions API";
+    homepage = "https://github.com/simonw/llm-openai-decisions";
+    changelog = "https://github.com/simonw/llm-openai-decisions/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index cb038a942d0e..bb849d668cb6 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -92,6 +92,7 @@ let
       llm-meta-ai ? false,
       llm-mistral ? false,
       llm-ollama ? false,
+      llm-openai-decisions ? false,
       llm-openai-plugin ? false,
       llm-openrouter ? false,
       llm-pdf-to-images ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a85bd746e924..b5e77da10c6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10278,6 +10278,8 @@ self: super: with self; {
 
   llm-ollama = callPackage ../development/python-modules/llm-ollama { };
 
+  llm-openai-decisions = callPackage ../development/python-modules/llm-openai-decisions { };
+
   llm-openai-plugin = callPackage ../development/python-modules/llm-openai-plugin { };
 
   llm-openrouter = callPackage ../development/python-modules/llm-openrouter { };
