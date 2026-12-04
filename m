From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llm-openai-via-codex: init at 0.1a0
Date: Fri, 04 Dec 2026 13:21:14 +0000
Message-ID: <597500.patch.539b440c8dc5@nixpkgs.nixlore.dev>
In-Reply-To: <597500@nixpkgs.nixlore.dev>
References: <597500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597500/commits/539b440c8dc5c2eddb4264309efaf61adfe86779
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llm-openai-via-codex/default.nix          | 47 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-openai-via-codex/default.nix

diff --git a/pkgs/development/python-modules/llm-openai-via-codex/default.nix b/pkgs/development/python-modules/llm-openai-via-codex/default.nix
new file mode 100644
index 000000000000..e8a902368490
--- /dev/null
+++ b/pkgs/development/python-modules/llm-openai-via-codex/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  llm-openai-via-codex,
+  openai,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "llm-openai-via-codex";
+  version = "0.1a0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-openai-via-codex";
+    tag = finalAttrs.version;
+    hash = "sha256-kYQXwmP0SdD/Pch+KMq//RwG+EdKpcdzZDPWW+XmNWI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    llm
+    openai
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_openai_via_codex" ];
+
+  passthru.tests = llm.mkPluginTest llm-openai-via-codex;
+
+  meta = {
+    description = "Access OpenAI models via a Codex subscription from LLM";
+    homepage = "https://github.com/simonw/llm-openai-via-codex";
+    changelog = "https://github.com/simonw/llm-openai-via-codex/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dwt ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index e25c09bf02da..c51700eb5aaf 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -94,6 +94,7 @@ let
       llm-ollama ? false,
       llm-openai-decisions ? false,
       llm-openai-plugin ? false,
+      llm-openai-via-codex ? false,
       llm-openrouter ? false,
       llm-pdf-to-images ? false,
       llm-perplexity ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0afd5cb7c0d1..e68760e9eb88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10384,6 +10384,8 @@ self: super: with self; {
 
   llm-openai-plugin = callPackage ../development/python-modules/llm-openai-plugin { };
 
+  llm-openai-via-codex = callPackage ../development/python-modules/llm-openai-via-codex { };
+
   llm-openrouter = callPackage ../development/python-modules/llm-openrouter { };
 
   llm-pdf-to-images = callPackage ../development/python-modules/llm-pdf-to-images { };
