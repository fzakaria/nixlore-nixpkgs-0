From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.markdown-to-confluence: init at 0.6.5
Date: Sun, 27 Sep 2026 18:36:03 +0000
Message-ID: <567590.patch.b8a39d278df9@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590/commits/b8a39d278df9a33644eb8a47aef61f2d9ff6eeae
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hunyadi/md2conf/compare/0.6.4...0.6.5

Assisted-by: OpenCode (GPT 6.1 Terra)
---
 .../markdown-to-confluence/default.nix        | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/markdown-to-confluence/default.nix

diff --git a/pkgs/development/python-modules/markdown-to-confluence/default.nix b/pkgs/development/python-modules/markdown-to-confluence/default.nix
new file mode 100644
index 000000000000..ca87f0a70777
--- /dev/null
+++ b/pkgs/development/python-modules/markdown-to-confluence/default.nix
@@ -0,0 +1,69 @@
+{
+  buildPythonPackage,
+  cattrs,
+  fetchFromGitHub,
+  lib,
+  lxml,
+  markdown,
+  orjson,
+  pathspec,
+  pymdown-extensions,
+  pytestCheckHook,
+  pyyaml,
+  requests,
+  setuptools,
+  truststore,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "markdown-to-confluence";
+  version = "0.6.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hunyadi";
+    repo = "md2conf";
+    tag = finalAttrs.version;
+    hash = "sha256-uDO72KcjG/O89qD0204t0SVkeF8uZsUa3bu9dLeqLCM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cattrs
+    lxml
+    markdown
+    orjson
+    pathspec
+    pymdown-extensions
+    pyyaml
+    requests
+    truststore
+  ];
+
+  pythonRelaxDeps = [
+    "cattrs" # https://github.com/NixOS/nixpkgs/pull/571488
+    "pymdown-extensions" # https://github.com/NixOS/nixpkgs/pull/571450
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Requires credentials and a live Confluence instance.
+    "integration_tests"
+  ];
+
+  pythonImportsCheck = [ "md2conf" ];
+
+  meta = {
+    description = "Publish Markdown files to Confluence wiki";
+    homepage = "https://github.com/hunyadi/md2conf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ attila ];
+    mainProgram = "md2conf";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 600e59e4f45c..0de50656bea4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2118,6 +2118,8 @@ with pkgs;
 
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
+  markdown-to-confluence = with python3Packages; toPythonApplication markdown-to-confluence;
+
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
 
   mhonarc = perlPackages.MHonArc;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2ce759b2cac..03627123694b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10754,6 +10754,8 @@ self: super: with self; {
 
   markdown-macros = callPackage ../development/python-modules/markdown-macros { };
 
+  markdown-to-confluence = callPackage ../development/python-modules/markdown-to-confluence { };
+
   markdown2 = callPackage ../development/python-modules/markdown2 { };
 
   markdownify = callPackage ../development/python-modules/markdownify { };
