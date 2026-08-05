From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.ast-grep-cli: init as stub
Date: Wed, 05 Aug 2026 16:05:04 +0000
Message-ID: <549573.patch.64ded90e5c61@nixpkgs.nixlore.dev>
In-Reply-To: <549573@nixpkgs.nixlore.dev>
References: <549573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549573/commits/64ded90e5c61d3c8fb78c2a4dde7e42e3b05d93a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ast-grep-cli/default.nix   | 32 +++++++++++++++++++
 .../stub/ast_grep_cli/__init__.py             |  0
 .../ast-grep-cli/stub/pyproject.toml          |  8 +++++
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/ast-grep-cli/default.nix
 create mode 100644 pkgs/development/python-modules/ast-grep-cli/stub/ast_grep_cli/__init__.py
 create mode 100644 pkgs/development/python-modules/ast-grep-cli/stub/pyproject.toml

diff --git a/pkgs/development/python-modules/ast-grep-cli/default.nix b/pkgs/development/python-modules/ast-grep-cli/default.nix
new file mode 100644
index 000000000000..fd48727417ee
--- /dev/null
+++ b/pkgs/development/python-modules/ast-grep-cli/default.nix
@@ -0,0 +1,32 @@
+{
+  ast-grep,
+  buildPythonPackage,
+  flit-core,
+}:
+
+buildPythonPackage {
+  pname = "ast-grep-cli";
+  inherit (ast-grep) version;
+  pyproject = true;
+
+  src = ./stub;
+
+  postUnpack = ''
+    substituteInPlace "$sourceRoot/pyproject.toml" \
+      --subst-var version
+  '';
+
+  build-system = [ flit-core ];
+
+  pythonImportsCheck = [ "ast_grep_cli" ];
+
+  meta = {
+    inherit (ast-grep.meta)
+      description
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+}
diff --git a/pkgs/development/python-modules/ast-grep-cli/stub/ast_grep_cli/__init__.py b/pkgs/development/python-modules/ast-grep-cli/stub/ast_grep_cli/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/python-modules/ast-grep-cli/stub/pyproject.toml b/pkgs/development/python-modules/ast-grep-cli/stub/pyproject.toml
new file mode 100644
index 000000000000..817a6ff6592d
--- /dev/null
+++ b/pkgs/development/python-modules/ast-grep-cli/stub/pyproject.toml
@@ -0,0 +1,8 @@
+[build-system]
+requires = ["flit_core"]
+build-backend = "flit_core.buildapi"
+
+[project]
+name = "ast-grep-cli"
+version = "@version@"
+description = "Structural Search and Rewrite code at large scale using precise AST pattern."
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04ab0065e256..06321498b2b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1413,6 +1413,8 @@ self: super: with self; {
 
   asserts = callPackage ../development/python-modules/asserts { };
 
+  ast-grep-cli = callPackage ../development/python-modules/ast-grep-cli { };
+
   ast-grep-py = callPackage ../development/python-modules/ast-grep-py { };
 
   ast-serialize = callPackage ../development/python-modules/ast-serialize { };
