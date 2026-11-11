From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] python3Packages.llm-keys-ui: init at 0.1
Date: Wed, 11 Nov 2026 00:14:21 +0000
Message-ID: <586490.patch.e5cd8f6ef338@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/e5cd8f6ef338e5b8c0c6a1bb1f186937f4f8b92c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-keys-ui/default.nix    | 54 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-keys-ui/default.nix

diff --git a/pkgs/development/python-modules/llm-keys-ui/default.nix b/pkgs/development/python-modules/llm-keys-ui/default.nix
new file mode 100644
index 000000000000..69cb39ecc8e5
--- /dev/null
+++ b/pkgs/development/python-modules/llm-keys-ui/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  httpx,
+  llm,
+  llm-keys-ui,
+  psutil,
+  pytestCheckHook,
+  starlette,
+  uvicorn,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-keys-ui";
+  version = "0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-keys-ui";
+    tag = finalAttrs.version;
+    hash = "sha256-RBGagIG0tSpbDv9uqY+1BXl/WgCAbJ3xyV3Wm6eCPQQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    llm
+    psutil
+    starlette
+    uvicorn
+  ];
+
+  nativeCheckInputs = [
+    httpx
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_keys_ui" ];
+
+  passthru.tests = llm.mkPluginTest llm-keys-ui;
+
+  meta = {
+    description = "Local web UI for managing LLM API keys";
+    homepage = "https://github.com/simonw/llm-keys-ui";
+    changelog = "https://github.com/simonw/llm-keys-ui/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 5060a8415390..4796aa7c1932 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -85,6 +85,7 @@ let
       llm-groq ? false,
       llm-hacker-news ? false,
       llm-jq ? false,
+      llm-keys-ui ? false,
       llm-llama-server ? false,
       llm-lmstudio ? false,
       llm-mistral ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b45e9ff2f38..bc2581b84e3c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10264,6 +10264,8 @@ self: super: with self; {
 
   llm-jq = callPackage ../development/python-modules/llm-jq { };
 
+  llm-keys-ui = callPackage ../development/python-modules/llm-keys-ui { };
+
   llm-llama-server = callPackage ../development/python-modules/llm-llama-server { };
 
   llm-lmstudio = callPackage ../development/python-modules/llm-lmstudio { };
