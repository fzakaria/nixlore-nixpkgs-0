From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] python3Packages.llm-tools-edit: init at 0.1a0
Date: Wed, 11 Nov 2026 00:14:26 +0000
Message-ID: <586490.patch.ff555d8f4b9a@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/ff555d8f4b9af75ad2fdb46c58925c8cff553b3c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-tools-edit/default.nix | 46 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-tools-edit/default.nix

diff --git a/pkgs/development/python-modules/llm-tools-edit/default.nix b/pkgs/development/python-modules/llm-tools-edit/default.nix
new file mode 100644
index 000000000000..3f3af98b2f72
--- /dev/null
+++ b/pkgs/development/python-modules/llm-tools-edit/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  llm-echo,
+  llm-tools-edit,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-tools-edit";
+  version = "0.1a0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-tools-edit";
+    tag = finalAttrs.version;
+    hash = "sha256-mWqZe6gfX16OlTxo20RmjSjmtaS2C1C5iW+KSnHOMdA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
+
+  nativeCheckInputs = [
+    llm-echo
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_tools_edit" ];
+
+  passthru.tests = llm.mkPluginTest llm-tools-edit;
+
+  meta = {
+    description = "LLM plugin providing tools for editing files";
+    homepage = "https://github.com/simonw/llm-tools-edit";
+    changelog = "https://github.com/simonw/llm-tools-edit/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index f9d29c3c9ae3..91cfb30acf54 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -102,6 +102,7 @@ let
       llm-templates-fabric ? false,
       llm-templates-github ? false,
       llm-tools-datasette ? false,
+      llm-tools-edit ? false,
       llm-tools-quickjs ? false,
       llm-tools-simpleeval ? false,
       llm-tools-sqlite ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b43a05a51773..49300d267097 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10300,6 +10300,8 @@ self: super: with self; {
 
   llm-tools-datasette = callPackage ../development/python-modules/llm-tools-datasette { };
 
+  llm-tools-edit = callPackage ../development/python-modules/llm-tools-edit { };
+
   llm-tools-quickjs = callPackage ../development/python-modules/llm-tools-quickjs { };
 
   llm-tools-simpleeval = callPackage ../development/python-modules/llm-tools-simpleeval { };
