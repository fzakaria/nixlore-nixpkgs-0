From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.giskard-agents: init at 1.0.2
Date: Tue, 08 Sep 2026 17:15:26 +0000
Message-ID: <561333.patch.b5c24015fbe6@nixpkgs.nixlore.dev>
In-Reply-To: <561333@nixpkgs.nixlore.dev>
References: <561333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561333/commits/b5c24015fbe6db0e0d37e16174c9b1228d030b8f
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giskard-agents/default.nix | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/giskard-agents/default.nix

diff --git a/pkgs/development/python-modules/giskard-agents/default.nix b/pkgs/development/python-modules/giskard-agents/default.nix
new file mode 100644
index 000000000000..4d5deb9a3da7
--- /dev/null
+++ b/pkgs/development/python-modules/giskard-agents/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  giskard-core,
+  giskard-llm,
+  griffe,
+  jinja2,
+  logfire-api,
+  numpy,
+  pydantic,
+  tenacity,
+  typing-extensions,
+
+  # optional-dependencies
+  litellm,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "giskard-agents";
+  version = "1.0.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "Giskard-AI";
+    repo = "giskard-oss";
+    tag = "giskard-agents/v${finalAttrs.version}";
+    hash = "sha256-21ahptjQr5jtNmHDYejSRmy4iJ4E8w6N4QMFa8j/zNc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libs/giskard-agents";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    giskard-core
+    giskard-llm
+    griffe
+    jinja2
+    logfire-api
+    numpy
+    pydantic
+    tenacity
+    typing-extensions
+  ];
+
+  # The google and all extras need google-genai 2.x. Currently, nixpkgs has 1.x.
+  optional-dependencies = {
+    litellm = [ litellm ];
+    openai = giskard-llm.optional-dependencies.openai;
+    anthropic = giskard-llm.optional-dependencies.anthropic;
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "giskard.agents" ];
+
+  meta = {
+    description = "Library that runs LLM completions and agents in parallel workflows";
+    homepage = "https://github.com/Giskard-AI/giskard-oss";
+    changelog = "https://github.com/Giskard-AI/giskard-oss/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gquetel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e554febd4ec6..8b9d88bb5451 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6839,6 +6839,8 @@ self: super: with self; {
 
   gipc = callPackage ../development/python-modules/gipc { };
 
+  giskard-agents = callPackage ../development/python-modules/giskard-agents { };
+
   giskard-core = callPackage ../development/python-modules/giskard-core { };
 
   giskard-llm = callPackage ../development/python-modules/giskard-llm { };
