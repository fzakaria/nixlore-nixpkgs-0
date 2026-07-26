From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.reflex: 0.9.4 -> 0.9.7
Date: Sun, 26 Jul 2026 19:27:35 +0000
Message-ID: <546042.patch.2af84eb01f01@nixpkgs.nixlore.dev>
In-Reply-To: <546042@nixpkgs.nixlore.dev>
References: <546042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546042/commits/2af84eb01f01b5f93986434d36928c0f8fd3d63b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/reflex-dev/reflex/releases/tag/v0.9.7
https://github.com/reflex-dev/reflex/releases/tag/v0.9.6
https://github.com/reflex-dev/reflex/releases/tag/v0.9.5
---
 .../python-modules/reflex/default.nix         | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index c311a85153ad..9593e7cfdded 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -47,6 +47,7 @@
   ruff,
   starlette-admin,
   uvicorn,
+  gitMinimal,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -81,6 +82,8 @@ let
       ]
       ++ lib.optional (pname != "hatch-reflex-pyi") subPkgs.hatch-reflex-pyi;
 
+      pythonRelaxDeps = [ "rich" ];
+
       preBuild = ''
         # for .ruff_cache and whatnot, written by hatch-reflex-pyi
         chmod -R +w ../..
@@ -98,14 +101,14 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "reflex";
-  version = "0.9.4";
+  version = "0.9.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CTW8p8cPSZnTMgXk9F6oHvbfIiTtgKZVvRygUZbccJw=";
+    hash = "sha256-r7lajRhNXe+cquCT6zzP/0lnnTZ6xN2BFaediUFCafQ=";
   };
 
   build-system = [
@@ -113,6 +116,25 @@ buildPythonPackage (finalAttrs: {
     uv-dynamic-versioning
   ];
 
+  pythonRelaxDeps = [
+    # pinned to satisfy pyright
+    # https://github.com/reflex-dev/reflex/commit/67489196035bacb2e4bb2fe6ae165088bc6db988
+    "wrapt"
+    # preemptive upper bound, doesn't seem breaking
+    "redis"
+    "rich"
+  ];
+  # pythonRelaxDeps is not sufficient
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"redis >=6.4,<8.0"' \
+        '"redis >=6.4,<9.0"' \
+      --replace-fail \
+        '"wrapt >=1.17.0,<2.2"' \
+        '"wrapt >=1.17.0"'
+  '';
+
   nativeBuildInputs = [
     ruff
   ];
@@ -168,6 +190,7 @@ buildPythonPackage (finalAttrs: {
     starlette-admin
     uvicorn
     versionCheckHook
+    gitMinimal
     writableTmpDirAsHomeHook
   ];
   versionCheckProgramArg = "--version";
@@ -210,9 +233,15 @@ buildPythonPackage (finalAttrs: {
     "tests/units/docgen/test_class_and_component.py"
     "tests/units/docgen/test_markdown.py"
     "tests/units/docgen/test_reflex_transformer.py"
+    "docs/app/tests/test_breadcrumbs.py"
+    "docs/app/tests/test_changelogs.py"
+    "docs/app/tests/test_doc_description.py"
     "docs/app/tests/test_doc_links.py"
     "docs/app/tests/test_docgen_double_eval.py"
 
+    # circular imports (reflex-integrations-docs)
+    "docs/app/tests/test_integrations.py"
+
     # circular imports (reflex-site-shared)
     "docs/app/tests/test_routes.py"
   ];
