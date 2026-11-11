From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] python3Packages.llm-tools-rag: init at 0.1.1
Date: Wed, 11 Nov 2026 00:14:28 +0000
Message-ID: <586490.patch.5a3a884bf659@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/5a3a884bf6591943751d845bc8b5f67371f71b03
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-tools-rag/default.nix  | 48 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-tools-rag/default.nix

diff --git a/pkgs/development/python-modules/llm-tools-rag/default.nix b/pkgs/development/python-modules/llm-tools-rag/default.nix
new file mode 100644
index 000000000000..f234d230ac22
--- /dev/null
+++ b/pkgs/development/python-modules/llm-tools-rag/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  llm-tools-rag,
+  pytestCheckHook,
+  sqlite-utils,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-tools-rag";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "daturkel";
+    repo = "llm-tools-rag";
+    tag = finalAttrs.version;
+    hash = "sha256-sFu0Tq7HWg8i4uHyRJP8RKIbhHHge3nAs6Ufv++dE9Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    llm
+    sqlite-utils
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_tools_rag" ];
+
+  passthru.tests = llm.mkPluginTest llm-tools-rag;
+
+  meta = {
+    description = "LLM tool plugin to enable searching over embeddings";
+    homepage = "https://github.com/daturkel/llm-tools-rag";
+    changelog = "https://github.com/daturkel/llm-tools-rag/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 2de06d49aed1..a58fc7082c73 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -105,6 +105,7 @@ let
       llm-tools-edit ? false,
       llm-tools-exa ? false,
       llm-tools-quickjs ? false,
+      llm-tools-rag ? false,
       llm-tools-simpleeval ? false,
       llm-tools-sqlite ? false,
       llm-venice ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58bad3db8dd6..b5b5f6a085bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10306,6 +10306,8 @@ self: super: with self; {
 
   llm-tools-quickjs = callPackage ../development/python-modules/llm-tools-quickjs { };
 
+  llm-tools-rag = callPackage ../development/python-modules/llm-tools-rag { };
+
   llm-tools-simpleeval = callPackage ../development/python-modules/llm-tools-simpleeval { };
 
   llm-tools-sqlite = callPackage ../development/python-modules/llm-tools-sqlite { };
