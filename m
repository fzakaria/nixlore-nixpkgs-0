From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-mcp-adapters: init at 0.3.2
Date: Tue, 29 Sep 2026 10:26:12 +0000
Message-ID: <568208.patch.412c49994bb5@nixpkgs.nixlore.dev>
In-Reply-To: <568208@nixpkgs.nixlore.dev>
References: <568208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568208/commits/412c49994bb52b3d934176db955825ae7e645d18
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-mcp-adapters/default.nix        | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-mcp-adapters/default.nix

diff --git a/pkgs/development/python-modules/langchain-mcp-adapters/default.nix b/pkgs/development/python-modules/langchain-mcp-adapters/default.nix
new file mode 100644
index 000000000000..c0cba553b074
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-mcp-adapters/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  langchain-core,
+  mcp,
+  typing-extensions,
+  dirty-equals,
+  langchain,
+  python,
+  pytest-asyncio,
+  pytest-socket,
+  pytest-timeout,
+  pytestCheckHook,
+  websockets,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "langchain-mcp-adapters";
+  version = "0.3.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain-mcp-adapters";
+    tag = "langchain-mcp-adapters==${finalAttrs.version}";
+    hash = "sha256-9MNVqju1Mhpwg80/RdknvRHgKa7GdAtwa2FIrlKXdEU=";
+  };
+
+  postPatch = ''
+    # 2 seconds is insufficient for subprocess startup sometimes
+    substituteInPlace tests/utils.py tests/conftest.py \
+      --replace-fail 'max_attempts = 20' 'max_attempts = 300'
+  '';
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [
+    langchain-core
+    mcp
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    dirty-equals
+    langchain
+    pytest-asyncio
+    pytest-socket
+    pytest-timeout
+    pytestCheckHook
+    websockets
+  ];
+
+  preCheck = ''
+    # the stdio launcher omits PYTHONPATH and in nix it causes problems because
+    # it is used to expose python deps. so provide python with the mcp sdk on
+    # PATH so it can be imported
+    export PATH="${lib.makeBinPath [ (python.withPackages (_: [ mcp ])) ]}:$PATH"
+  '';
+
+  pythonImportsCheck = [ "langchain_mcp_adapters" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=langchain-mcp-adapters==(.*)" ];
+  };
+
+  meta = {
+    description = "Make Anthropic Model Context Protocol (MCP) tools compatible with LangChain and LangGraph agents";
+    homepage = "https://github.com/langchain-ai/langchain-mcp-adapters";
+    changelog = "https://github.com/langchain-ai/langchain-mcp-adapters/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aaravrav ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..bda27a377ddf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9303,6 +9303,8 @@ self: super: with self; {
 
   langchain-huggingface = callPackage ../development/python-modules/langchain-huggingface { };
 
+  langchain-mcp-adapters = callPackage ../development/python-modules/langchain-mcp-adapters { };
+
   langchain-mistralai = callPackage ../development/python-modules/langchain-mistralai { };
 
   langchain-mongodb = callPackage ../development/python-modules/langchain-mongodb { };
