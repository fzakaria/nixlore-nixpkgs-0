From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mkdocs-test: init at 0.5.6
Date: Tue, 02 Sep 2025 21:33:53 +0000
Message-ID: <439723.patch.fa79411c9479@nixpkgs.nixlore.dev>
In-Reply-To: <439723@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723/commits/fa79411c9479d6b227866220d8b36ad2dac25c1c
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-test/default.nix    | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-test/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-test/default.nix b/pkgs/development/python-modules/mkdocs-test/default.nix
new file mode 100644
index 000000000000..c67d7dde8dac
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-test/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  beautifulsoup4,
+  markdown,
+  mkdocs,
+  pandas,
+  pyyaml,
+  rich,
+  super-collections,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-test";
+  version = "0.5.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fralau";
+    repo = "mkdocs-test";
+    tag = "v${version}";
+    hash = "sha256-dUJzjL96OrFukEVMdKxuzjo3FqC72n5zG/SpYmF/Wpg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    markdown
+    mkdocs
+    pandas
+    pyyaml
+    rich
+    super-collections
+  ];
+
+  pythonImportsCheck = [
+    "mkdocs_test"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mkdocs
+  ]
+  ++ pandas.optional-dependencies.html;
+
+  meta = {
+    changelog = "https://github.com/fralau/mkdocs-test/releases/tag/${src.tag}";
+    description = "Framework for testing MkDocs projects";
+    homepage = "https://github.com/fralau/mkdocs-test";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marcel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ddf6629f267..eee4ef9f680a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9465,6 +9465,8 @@ self: super: with self; {
     callPackage ../development/python-modules/mkdocs-table-reader-plugin
       { };
 
+  mkdocs-test = callPackage ../development/python-modules/mkdocs-test { };
+
   mkdocstrings = callPackage ../development/python-modules/mkdocstrings { };
 
   mkdocstrings-python = callPackage ../development/python-modules/mkdocstrings-python { };
