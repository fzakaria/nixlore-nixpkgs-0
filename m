From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] python3Packages.llm-meta-ai: init at 0.2
Date: Wed, 11 Nov 2026 00:14:23 +0000
Message-ID: <586490.patch.f496558b5e27@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/f496558b5e2738f20272dd601a92dbd6dc04aa09
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-meta-ai/default.nix    | 50 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-meta-ai/default.nix

diff --git a/pkgs/development/python-modules/llm-meta-ai/default.nix b/pkgs/development/python-modules/llm-meta-ai/default.nix
new file mode 100644
index 000000000000..b3074a4af8cb
--- /dev/null
+++ b/pkgs/development/python-modules/llm-meta-ai/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  httpx,
+  llm,
+  llm-meta-ai,
+  pytest-httpx,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-meta-ai";
+  version = "0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-meta-ai";
+    tag = finalAttrs.version;
+    hash = "sha256-DmKgm2IUxRvG6Ar6pkUVCJR2d+Hoc4kjxvGEITuDJgw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    httpx
+    llm
+  ];
+
+  nativeCheckInputs = [
+    pytest-httpx
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_meta_ai" ];
+
+  passthru.tests = llm.mkPluginTest llm-meta-ai;
+
+  meta = {
+    description = "LLM plugin for the Meta AI API";
+    homepage = "https://github.com/simonw/llm-meta-ai";
+    changelog = "https://github.com/simonw/llm-meta-ai/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 255bb9d1b404..cb038a942d0e 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -89,6 +89,7 @@ let
       llm-llama-server ? false,
       llm-lmstudio ? false,
       llm-mcp-client ? false,
+      llm-meta-ai ? false,
       llm-mistral ? false,
       llm-ollama ? false,
       llm-openai-plugin ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 725511bf8b88..a85bd746e924 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10272,6 +10272,8 @@ self: super: with self; {
 
   llm-mcp-client = callPackage ../development/python-modules/llm-mcp-client { };
 
+  llm-meta-ai = callPackage ../development/python-modules/llm-meta-ai { };
+
   llm-mistral = callPackage ../development/python-modules/llm-mistral { };
 
   llm-ollama = callPackage ../development/python-modules/llm-ollama { };
