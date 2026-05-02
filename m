From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.mdx-breakless-lists: init at 1.0.1
Date: Sat, 02 May 2026 17:42:26 +0000
Message-ID: <515917.patch.b99441f896a3@nixpkgs.nixlore.dev>
In-Reply-To: <515917@nixpkgs.nixlore.dev>
References: <515917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515917/commits/b99441f896a3286de860aff7ae3d1c0ab8328dc2
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mdx-breakless-lists/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdx-breakless-lists/default.nix

diff --git a/pkgs/development/python-modules/mdx-breakless-lists/default.nix b/pkgs/development/python-modules/mdx-breakless-lists/default.nix
new file mode 100644
index 000000000000..312b793c2548
--- /dev/null
+++ b/pkgs/development/python-modules/mdx-breakless-lists/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  markdown,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mdx-breakless-lists";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamb70";
+    repo = "mdx-breakless-lists";
+    tag = "v${version}";
+    hash = "sha256-V0Bl1BCMXoQTeWC3WVzvfGY2RTirtCGqkGz8IGcuqRQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ markdown ];
+
+  pythonImportsCheck = [ "mdx_breakless_lists" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "mdx_breakless_lists/tests.py" ];
+
+  meta = {
+    description = "Extension for Python-Markdown that allows lists without requiring a line break above them";
+    homepage = "https://github.com/adamb70/mdx-breakless-lists";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaction ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9492e8b4550b..e608a553b2e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10696,6 +10696,8 @@ self: super: with self; {
 
   mdutils = callPackage ../development/python-modules/mdutils { };
 
+  mdx-breakless-lists = callPackage ../development/python-modules/mdx-breakless-lists { };
+
   mdx-truly-sane-lists = callPackage ../development/python-modules/mdx-truly-sane-lists { };
 
   mdx-wikilink-plus = callPackage ../development/python-modules/mdx-wikilink-plus { };
