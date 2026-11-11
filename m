From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] python3Packages.llm-fragments-site-text: init at 0.1.0
Date: Wed, 11 Nov 2026 00:14:20 +0000
Message-ID: <586490.patch.43476b962553@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/43476b962553d74fd995e89fa0475894c90cfb3f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llm-fragments-site-text/default.nix       | 53 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-fragments-site-text/default.nix

diff --git a/pkgs/development/python-modules/llm-fragments-site-text/default.nix b/pkgs/development/python-modules/llm-fragments-site-text/default.nix
new file mode 100644
index 000000000000..3931781c11a9
--- /dev/null
+++ b/pkgs/development/python-modules/llm-fragments-site-text/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  httpx,
+  llm,
+  llm-fragments-site-text,
+  pytest-httpx,
+  pytestCheckHook,
+  trafilatura,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-fragments-site-text";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "daturkel";
+    repo = "llm-fragments-site-text";
+    tag = finalAttrs.version;
+    hash = "sha256-JzD72tMd3wIK6TeQ60LCB4DsIMCpF/zqPbqbzjVNYB0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    # Imported directly but not declared upstream.
+    httpx
+    llm
+    trafilatura
+  ];
+
+  nativeCheckInputs = [
+    pytest-httpx
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_fragments_site_text" ];
+
+  passthru.tests = llm.mkPluginTest llm-fragments-site-text;
+
+  meta = {
+    description = "LLM fragment loader that runs URLs through Trafilatura to get plain text";
+    homepage = "https://github.com/daturkel/llm-fragments-site-text";
+    changelog = "https://github.com/daturkel/llm-fragments-site-text/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index d5f0c8de2a03..5060a8415390 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -75,6 +75,7 @@ let
       llm-fragments-pdf ? false,
       llm-fragments-pypi ? false,
       llm-fragments-reader ? false,
+      llm-fragments-site-text ? false,
       llm-fragments-symbex ? false,
       llm-gemini ? false,
       llm-gguf ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6fa0dca3b7b..9b45e9ff2f38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10244,6 +10244,8 @@ self: super: with self; {
 
   llm-fragments-reader = callPackage ../development/python-modules/llm-fragments-reader { };
 
+  llm-fragments-site-text = callPackage ../development/python-modules/llm-fragments-site-text { };
+
   llm-fragments-symbex = callPackage ../development/python-modules/llm-fragments-symbex { };
 
   llm-gemini = callPackage ../development/python-modules/llm-gemini { };
