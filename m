From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] python3Packages.llm-public-ai: init at 0.1
Date: Wed, 11 Nov 2026 00:14:25 +0000
Message-ID: <586490.patch.77669e29ca8f@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/77669e29ca8f8a6b8c8a0cfa6868a3579d154df5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-public-ai/default.nix  | 52 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-public-ai/default.nix

diff --git a/pkgs/development/python-modules/llm-public-ai/default.nix b/pkgs/development/python-modules/llm-public-ai/default.nix
new file mode 100644
index 000000000000..14278c16780d
--- /dev/null
+++ b/pkgs/development/python-modules/llm-public-ai/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  httpx,
+  llm,
+  llm-public-ai,
+  pytest-asyncio,
+  pytest-recording,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-public-ai";
+  version = "0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-public-ai";
+    tag = finalAttrs.version;
+    hash = "sha256-QO02izDvIHfMscHpcA88KO1bCMmmn41ivTIGWcJbkMc=";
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
+    pytest-asyncio
+    pytest-recording
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_public_ai" ];
+
+  passthru.tests = llm.mkPluginTest llm-public-ai;
+
+  meta = {
+    description = "LLM models from publicai.co";
+    homepage = "https://github.com/simonw/llm-public-ai";
+    changelog = "https://github.com/simonw/llm-public-ai/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index bb849d668cb6..f9d29c3c9ae3 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -97,6 +97,7 @@ let
       llm-openrouter ? false,
       llm-pdf-to-images ? false,
       llm-perplexity ? false,
+      llm-public-ai ? false,
       llm-sentence-transformers ? false,
       llm-templates-fabric ? false,
       llm-templates-github ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5e77da10c6d..b43a05a51773 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10288,6 +10288,8 @@ self: super: with self; {
 
   llm-perplexity = callPackage ../development/python-modules/llm-perplexity { };
 
+  llm-public-ai = callPackage ../development/python-modules/llm-public-ai { };
+
   llm-sandbox = callPackage ../development/python-modules/llm-sandbox { };
 
   llm-sentence-transformers = callPackage ../development/python-modules/llm-sentence-transformers { };
