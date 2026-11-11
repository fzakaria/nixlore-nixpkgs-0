From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] python3Packages.llm-tools-exa: init at 0.5.0
Date: Wed, 11 Nov 2026 00:14:27 +0000
Message-ID: <586490.patch.9b651ae19da6@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/9b651ae19da61f264917bc84d407d59627701eb0
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-tools-exa/default.nix  | 48 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-tools-exa/default.nix

diff --git a/pkgs/development/python-modules/llm-tools-exa/default.nix b/pkgs/development/python-modules/llm-tools-exa/default.nix
new file mode 100644
index 000000000000..e7282c7fc60f
--- /dev/null
+++ b/pkgs/development/python-modules/llm-tools-exa/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  exa-py,
+  llm,
+  llm-tools-exa,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-tools-exa";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "daturkel";
+    repo = "llm-tools-exa";
+    tag = finalAttrs.version;
+    hash = "sha256-LOG9j0LtUw4ZYXFLnsiIChXI4j4hHA7WjXGqNLCwew0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    exa-py
+    llm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_tools_exa" ];
+
+  passthru.tests = llm.mkPluginTest llm-tools-exa;
+
+  meta = {
+    description = "LLM tool plugin to enable web search with Exa";
+    homepage = "https://github.com/daturkel/llm-tools-exa";
+    changelog = "https://github.com/daturkel/llm-tools-exa/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 91cfb30acf54..2de06d49aed1 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -103,6 +103,7 @@ let
       llm-templates-github ? false,
       llm-tools-datasette ? false,
       llm-tools-edit ? false,
+      llm-tools-exa ? false,
       llm-tools-quickjs ? false,
       llm-tools-simpleeval ? false,
       llm-tools-sqlite ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49300d267097..58bad3db8dd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10302,6 +10302,8 @@ self: super: with self; {
 
   llm-tools-edit = callPackage ../development/python-modules/llm-tools-edit { };
 
+  llm-tools-exa = callPackage ../development/python-modules/llm-tools-exa { };
+
   llm-tools-quickjs = callPackage ../development/python-modules/llm-tools-quickjs { };
 
   llm-tools-simpleeval = callPackage ../development/python-modules/llm-tools-simpleeval { };
