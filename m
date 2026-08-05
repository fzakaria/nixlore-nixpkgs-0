From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.textual-fastdatatable: 0.14.0 -> 0.17.0
Date: Wed, 05 Aug 2026 21:36:53 +0000
Message-ID: <549681.patch.3201c79654ea@nixpkgs.nixlore.dev>
In-Reply-To: <549681@nixpkgs.nixlore.dev>
References: <549681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549681/commits/3201c79654eae91a7a034758372e121048c9ee5f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/tconbeer/textual-fastdatatable/compare/v0.14.0...v0.17.0

Changelog:
https://github.com/tconbeer/textual-fastdatatable/releases/tag/v0.17.0
---
 .../textual-fastdatatable/default.nix         | 37 +++++++++----------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/textual-fastdatatable/default.nix b/pkgs/development/python-modules/textual-fastdatatable/default.nix
index 691f3031cfb6..cd090e9e9bb8 100644
--- a/pkgs/development/python-modules/textual-fastdatatable/default.nix
+++ b/pkgs/development/python-modules/textual-fastdatatable/default.nix
@@ -2,38 +2,43 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
-  pandas,
+
+  # dependencies
   pyarrow,
-  pytz,
   textual,
-  tzdata,
+  typing-extensions,
+
+  # optional-dependencies
   polars,
+
+  # tests
   pytest-asyncio,
   pytest-textual-snapshot,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "textual-fastdatatable";
-  version = "0.14.0";
+  version = "0.17.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "textual-fastdatatable";
-    tag = "v${version}";
-    hash = "sha256-gm1h+r8rZO1/9sXoNwqVuBbv7CpZm2a3YAMHRHGg5uo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aDbYwPISsmk9af3yQWh4ClHj3SRljzBMVxvYgWk61rM=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
-    pandas
     pyarrow
-    pytz
     textual
-    tzdata
+    typing-extensions
   ]
   ++ textual.optional-dependencies.syntax;
 
@@ -46,13 +51,7 @@ buildPythonPackage rec {
     pytest-textual-snapshot
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  pythonRelaxDeps = [
-    "numpy"
-    "pandas"
-    "pyarrow"
-  ];
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "textual_fastdatatable" ];
 
@@ -64,8 +63,8 @@ buildPythonPackage rec {
   meta = {
     description = "Performance-focused reimplementation of Textual's DataTable widget, with a pluggable data storage backend";
     homepage = "https://github.com/tconbeer/textual-fastdatatable";
-    changelog = "https://github.com/tconbeer/textual-fastdatatable/releases/tag/${src.tag}";
+    changelog = "https://github.com/tconbeer/textual-fastdatatable/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pcboy ];
   };
-}
+})
