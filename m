From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.ast-comments: init at 1.3.0
Date: Thu, 09 Jul 2026 18:39:00 +0000
Message-ID: <540082.patch.f00c222aa9a0@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/f00c222aa9a06e78d5e5b8b4364275046b32a836
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ast-comments/default.nix   | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/ast-comments/default.nix

diff --git a/pkgs/development/python-modules/ast-comments/default.nix b/pkgs/development/python-modules/ast-comments/default.nix
new file mode 100644
index 000000000000..3b0789b74261
--- /dev/null
+++ b/pkgs/development/python-modules/ast-comments/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  poetry-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ast-comments";
+  version = "1.3.0";
+  src = fetchFromGitHub {
+    owner = "t3rn0";
+    repo = "ast-comments";
+    tag = finalAttrs.version;
+    hash = "sha256-Ji0nFjoNAtLQk7334GYZpe+TNn6+M9h1meJeI5v82M0=";
+  };
+  pyproject = true;
+  build-system = [ poetry-core ];
+  meta = {
+    description = "A Python extension to the built-in `ast` module that preserves comments in the Abstract Syntax Tree. This library finds comments in source code and includes them as nodes in the parsed AST.";
+    homepage = "https://github.com/t3rn0/ast-comments";
+    changelog = "https://github.com/t3rn0/ast-comments/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9527ef113b7..2717c28658c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1457,6 +1457,8 @@ self: super: with self; {
 
   asserts = callPackage ../development/python-modules/asserts { };
 
+  ast-comments = callPackage ../development/python-modules/ast-comments { };
+
   ast-grep-cli = callPackage ../development/python-modules/ast-grep-cli { };
 
   ast-grep-py = callPackage ../development/python-modules/ast-grep-py { };
