From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] python3Packages.llm-all-models-async: init at 0.1
Date: Wed, 11 Nov 2026 00:14:17 +0000
Message-ID: <586490.patch.39eeab7f294d@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/39eeab7f294db00100e6dea6684a5c2352c85e20
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llm-all-models-async/default.nix          | 46 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-all-models-async/default.nix

diff --git a/pkgs/development/python-modules/llm-all-models-async/default.nix b/pkgs/development/python-modules/llm-all-models-async/default.nix
new file mode 100644
index 000000000000..6d0b473a0f00
--- /dev/null
+++ b/pkgs/development/python-modules/llm-all-models-async/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  llm-all-models-async,
+  pytest-asyncio,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-all-models-async";
+  version = "0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-all-models-async";
+    tag = finalAttrs.version;
+    hash = "sha256-fO0rsW2THOuki2uped0HJtpKpL7PpDawF0hV9OOUBvc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_all_models_async" ];
+
+  passthru.tests = llm.mkPluginTest llm-all-models-async;
+
+  meta = {
+    description = "Make all LLM sync models available as async";
+    homepage = "https://github.com/simonw/llm-all-models-async";
+    changelog = "https://github.com/simonw/llm-all-models-async/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 732f00c4c2ed..7d8a4292380e 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -63,6 +63,7 @@ let
   withPlugins =
     # Keep this list up to date with the plugins in python3Packages!
     {
+      llm-all-models-async ? false,
       llm-anthropic ? false,
       llm-cmd ? false,
       llm-command-r ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c5582c39981..60d0c983ce12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10220,6 +10220,8 @@ self: super: with self; {
 
   llm = callPackage ../development/python-modules/llm { };
 
+  llm-all-models-async = callPackage ../development/python-modules/llm-all-models-async { };
+
   llm-anthropic = callPackage ../development/python-modules/llm-anthropic { };
 
   llm-cmd = callPackage ../development/python-modules/llm-cmd { };
