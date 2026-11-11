From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] python3Packages.llm-mcp-client: init at 0.1a0
Date: Wed, 11 Nov 2026 00:14:22 +0000
Message-ID: <586490.patch.9626f2914571@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/9626f291457107f422bfef39611567b177b0f06f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-mcp-client/default.nix | 50 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-mcp-client/default.nix

diff --git a/pkgs/development/python-modules/llm-mcp-client/default.nix b/pkgs/development/python-modules/llm-mcp-client/default.nix
new file mode 100644
index 000000000000..1b65288473b0
--- /dev/null
+++ b/pkgs/development/python-modules/llm-mcp-client/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  llm-mcp-client,
+  mcp,
+  pytest-asyncio,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-mcp-client";
+  version = "0.1a0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-mcp-client";
+    tag = finalAttrs.version;
+    hash = "sha256-XEWx3olxtwlk9wVRH7bwuXCqfrZxkk8NIrd919Q9Mes=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    llm
+    mcp
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_mcp_client" ];
+
+  passthru.tests = llm.mkPluginTest llm-mcp-client;
+
+  meta = {
+    description = "Access tools from MCP servers as LLM tools";
+    homepage = "https://github.com/simonw/llm-mcp-client";
+    changelog = "https://github.com/simonw/llm-mcp-client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 4796aa7c1932..255bb9d1b404 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -88,6 +88,7 @@ let
       llm-keys-ui ? false,
       llm-llama-server ? false,
       llm-lmstudio ? false,
+      llm-mcp-client ? false,
       llm-mistral ? false,
       llm-ollama ? false,
       llm-openai-plugin ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2581b84e3c..725511bf8b88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10270,6 +10270,8 @@ self: super: with self; {
 
   llm-lmstudio = callPackage ../development/python-modules/llm-lmstudio { };
 
+  llm-mcp-client = callPackage ../development/python-modules/llm-mcp-client { };
+
   llm-mistral = callPackage ../development/python-modules/llm-mistral { };
 
   llm-ollama = callPackage ../development/python-modules/llm-ollama { };
