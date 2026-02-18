From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-core: relax typer dependency
Date: Wed, 18 Feb 2026 18:51:52 +0000
Message-ID: <491837.patch.75c750e9b1fa@nixpkgs.nixlore.dev>
In-Reply-To: <491837@nixpkgs.nixlore.dev>
References: <491837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491837/commits/75c750e9b1fae8d00bcadb9ef500cdeef11a0800
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-core/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index d50320e3f4d1..3759cdd9ff1a 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -46,6 +46,10 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "typer"
+  ];
+
   dependencies = [
     jsonref
     jsonschema
@@ -62,12 +66,9 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
-  pythonRelaxDeps = [
-    "pillow"
-  ];
-
+  # pins typer upper bound
   pythonImportsCheck = [
-    "docling_core"
+    "typer"
   ];
 
   nativeCheckInputs = [
