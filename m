From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tree-sitter-typescript: init at 0.23.2
Date: Wed, 05 Aug 2026 20:42:18 +0000
Message-ID: <549666.patch.5840771d86ec@nixpkgs.nixlore.dev>
In-Reply-To: <549666@nixpkgs.nixlore.dev>
References: <549666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549666/commits/5840771d86ec8f41ab424e921f01721470163172
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TypeScript grammar for tree-sitter

https://github.com/tree-sitter/tree-sitter-typescript
---
 .../tree-sitter-typescript/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/tree-sitter-typescript/default.nix

diff --git a/pkgs/development/python-modules/tree-sitter-typescript/default.nix b/pkgs/development/python-modules/tree-sitter-typescript/default.nix
new file mode 100644
index 000000000000..45ecab1ef036
--- /dev/null
+++ b/pkgs/development/python-modules/tree-sitter-typescript/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  tree-sitter,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tree-sitter-typescript";
+  version = "0.23.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tree-sitter";
+    repo = "tree-sitter-typescript";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CU55+YoFJb6zWbJnbd38B7iEGkhukSVpBN7sli6GkGY=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    core = [
+      tree-sitter
+    ];
+  };
+
+  # There are no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "tree_sitter_typescript" ];
+
+  meta = {
+    description = "TypeScript grammar for tree-sitter";
+    homepage = "https://github.com/tree-sitter/tree-sitter-typescript";
+    changelog = "https://github.com/tree-sitter/tree-sitter-typescript/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d65a5f79f723..3e109b2207be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20754,6 +20754,8 @@ self: super: with self; {
 
   tree-sitter-sql = callPackage ../development/python-modules/tree-sitter-sql { };
 
+  tree-sitter-typescript = callPackage ../development/python-modules/tree-sitter-typescript { };
+
   tree-sitter-yaml = callPackage ../development/python-modules/tree-sitter-yaml { };
 
   tree-sitter-zeek = callPackage ../development/python-modules/tree-sitter-zeek { };
