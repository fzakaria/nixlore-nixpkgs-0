From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-google-vertexai: init at 3.2.4
Date: Tue, 29 Sep 2026 10:30:13 +0000
Message-ID: <568211.patch.02012371d3e5@nixpkgs.nixlore.dev>
In-Reply-To: <568211@nixpkgs.nixlore.dev>
References: <568211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568211/commits/02012371d3e55b576fd550a658b51e77c18960ca
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-google-vertexai/default.nix     | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-google-vertexai/default.nix

diff --git a/pkgs/development/python-modules/langchain-google-vertexai/default.nix b/pkgs/development/python-modules/langchain-google-vertexai/default.nix
new file mode 100644
index 000000000000..ca04f6ff59dd
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-google-vertexai/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  bottleneck,
+  google-cloud-aiplatform,
+  google-cloud-storage,
+  google-cloud-vectorsearch,
+  httpx,
+  httpx-sse,
+  langchain-core,
+  numexpr,
+  pyarrow,
+  pydantic,
+  validators,
+  anthropic,
+  freezegun,
+  google-api-python-client,
+  langchain,
+  langchain-tests,
+  pytest-asyncio,
+  pytest-mock,
+  pytest-recording,
+  pytest-socket,
+  pytestCheckHook,
+  syrupy,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "langchain-google-vertexai";
+  version = "3.2.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain-google";
+    tag = "libs/vertexai/v${finalAttrs.version}";
+    hash = "sha256-Z3BJLLi1NZ0vDjP4WvmT1fRK0l2lDUqpCfFLQ1G++U8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libs/vertexai";
+
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [ "pyarrow" ];
+
+  dependencies = [
+    bottleneck
+    google-cloud-aiplatform
+    google-cloud-storage
+    google-cloud-vectorsearch
+    httpx
+    httpx-sse
+    langchain-core
+    numexpr
+    pyarrow
+    pydantic
+    validators
+  ];
+
+  optional-dependencies.anthropic = [ anthropic ];
+
+  nativeCheckInputs = [
+    anthropic
+    freezegun
+    google-api-python-client
+    langchain
+    langchain-tests
+    pytest-asyncio
+    pytest-mock
+    pytest-recording
+    pytest-socket
+    pytestCheckHook
+    syrupy
+  ];
+
+  enabledTestPaths = [ "tests/unit_tests" ];
+
+  pythonImportsCheck = [ "langchain_google_vertexai" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=libs/vertexai/v(.*)" ];
+  };
+
+  meta = {
+    description = "Integration package connecting Google VertexAI and LangChain";
+    homepage = "https://github.com/langchain-ai/langchain-google/tree/main/libs/vertexai";
+    changelog = "https://github.com/langchain-ai/langchain-google/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aaravrav ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..c4265b9721b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9299,6 +9299,8 @@ self: super: with self; {
 
   langchain-google-genai = callPackage ../development/python-modules/langchain-google-genai { };
 
+  langchain-google-vertexai = callPackage ../development/python-modules/langchain-google-vertexai { };
+
   langchain-groq = callPackage ../development/python-modules/langchain-groq { };
 
   langchain-huggingface = callPackage ../development/python-modules/langchain-huggingface { };
