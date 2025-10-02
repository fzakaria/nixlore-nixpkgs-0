From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tree-sitter-zeek: init at 0.2.9
Date: Thu, 02 Oct 2025 02:14:59 +0000
Message-ID: <447878.patch.b8f1d99ca276@nixpkgs.nixlore.dev>
In-Reply-To: <447878@nixpkgs.nixlore.dev>
References: <447878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447878/commits/b8f1d99ca276591e469301b2b7fda2acaf0c43c6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-zeek/default.nix              | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/tree-sitter-zeek/default.nix

diff --git a/pkgs/development/python-modules/tree-sitter-zeek/default.nix b/pkgs/development/python-modules/tree-sitter-zeek/default.nix
new file mode 100644
index 000000000000..6cf9524de186
--- /dev/null
+++ b/pkgs/development/python-modules/tree-sitter-zeek/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  tree-sitter,
+}:
+
+buildPythonPackage rec {
+  pname = "tree-sitter-zeek";
+  version = "0.2.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "zeek";
+    repo = "tree-sitter-zeek";
+    tag = "v${version}";
+    hash = "sha256-0ixZAJ940mYIPD//RJVJ3PAVdY/jtYNJ5+WIlq+zfnY=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    core = [ tree-sitter ];
+  };
+
+  pythonImportsCheck = [ "tree_sitter_zeek" ];
+
+  meta = {
+    description = "Tree-sitter grammar for the Zeek scripting language";
+    homepage = "https://github.com/zeek/tree-sitter-zeek";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      mdaniels5757
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf17237c5b1..c4fc4b16a77e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18715,6 +18715,8 @@ self: super: with self; {
 
   tree-sitter-yaml = callPackage ../development/python-modules/tree-sitter-yaml { };
 
+  tree-sitter-zeek = callPackage ../development/python-modules/tree-sitter-zeek { };
+
   treelib = callPackage ../development/python-modules/treelib { };
 
   treelog = callPackage ../development/python-modules/treelog { };
