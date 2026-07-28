From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tree-sitter-grammars.*: fix pname
Date: Tue, 28 Jul 2026 13:22:33 +0000
Message-ID: <546689.patch.c60a9e982c1e@nixpkgs.nixlore.dev>
In-Reply-To: <546689@nixpkgs.nixlore.dev>
References: <546689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546689/commits/c60a9e982c1ec7a848e74e998a161e909a961e7b
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new python metadata check enforces that the pname is the same as
in the actual python metadata the name of the package.
---
 .../python-modules/tree-sitter-grammars/default.nix          | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
index c2ab41f35662..6f72c6ca703f 100644
--- a/pkgs/development/python-modules/tree-sitter-grammars/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
@@ -27,7 +27,6 @@ let
     )
   ];
   snakeCaseName = lib.replaceStrings [ "-" ] [ "_" ] name;
-  drvPrefix = "python-${name}";
   # If the name of the grammar attribute differs from the grammar's symbol name,
   # it could cause a symbol mismatch at load time. This manually curated collection
   # of overrides ensures the binding can find the correct symbol
@@ -39,12 +38,12 @@ let
 in
 buildPythonPackage {
   inherit version;
-  pname = drvPrefix;
+  pname = name;
   pyproject = true;
   build-system = [ setuptools ];
 
   src = symlinkJoin {
-    name = "${drvPrefix}-source";
+    name = "${name}-source";
     paths = [
       (writeTextDir "${snakeCaseName}/__init__.py" /* python */ ''
         # AUTO-GENERATED DO NOT EDIT
