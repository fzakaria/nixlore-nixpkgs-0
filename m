From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.pydantic-core: 2.33.2 -> 2.41.5
Date: Tue, 18 Nov 2025 01:09:46 +0000
Message-ID: <462746.patch.dd9cc028f03f@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/dd9cc028f03f6781533a2ef1d44a3d1675c70482
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/pydantic-core/compare/v2.33.2...v2.41.5

Changelog: https://github.com/pydantic/pydantic-core/releases/tag/v2.35.0
           https://github.com/pydantic/pydantic-core/releases/tag/v2.35.1
           https://github.com/pydantic/pydantic-core/releases/tag/v2.35.2
           https://github.com/pydantic/pydantic-core/releases/tag/v2.36.0
           https://github.com/pydantic/pydantic-core/releases/tag/v2.37.0
           https://github.com/pydantic/pydantic-core/releases/tag/v2.37.1
           https://github.com/pydantic/pydantic-core/releases/tag/v2.37.2
           https://github.com/pydantic/pydantic-core/releases/tag/v2.38.0
           https://github.com/pydantic/pydantic-core/releases/tag/v2.39.0
           https://github.com/pydantic/pydantic-core/releases/tag/v2.40.0
           https://github.com/pydantic/pydantic-core/releases/tag/v2.40.1
           https://github.com/pydantic/pydantic-core/releases/tag/v2.41.0
           https://github.com/pydantic/pydantic-core/releases/tag/v2.41.1
           https://github.com/pydantic/pydantic-core/releases/tag/v2.41.2
           https://github.com/pydantic/pydantic-core/releases/tag/v2.41.5
---
 .../python-modules/pydantic-core/default.nix  | 46 ++++++++-----------
 1 file changed, 18 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index 4f2e51111c90..c59679649a88 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -1,84 +1,74 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
   fetchFromGitHub,
   cargo,
   rustPlatform,
   rustc,
-  libiconv,
   typing-extensions,
   pytestCheckHook,
   hypothesis,
+  inline-snapshot,
+  pytest-benchmark,
+  pytest-run-parallel,
   pytest-timeout,
   pytest-mock,
   dirty-equals,
   pydantic,
+  typing-inspection,
 }:
 
 let
   pydantic-core = buildPythonPackage rec {
     pname = "pydantic-core";
-    version = "2.33.2";
+    version = "2.41.5";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "pydantic";
       repo = "pydantic-core";
       tag = "v${version}";
-      hash = "sha256-2jUkd/Y92Iuq/A31cevqjZK4bCOp+AEC/MAnHSt2HLY=";
+      hash = "sha256-oIYHLSep8tWOXEaUybXG8Gv9WBoPGQ1Aj7QyqYksvMw=";
     };
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit pname version src;
-      hash = "sha256-MY6Gxoz5Q7nCptR+zvdABh2agfbpqOtfTtor4pmkb9c=";
+      hash = "sha256-Kvc0a34C6oGc9oS/iaPaazoVUWn5ABUgrmPa/YocV+Y=";
     };
 
     nativeBuildInputs = [
       cargo
       rustPlatform.cargoSetupHook
-      rustc
-    ];
-
-    build-system = [
       rustPlatform.maturinBuildHook
-      typing-extensions
+      rustc
     ];
 
-    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
     dependencies = [ typing-extensions ];
 
     pythonImportsCheck = [ "pydantic_core" ];
 
-    # escape infinite recursion with pydantic via dirty-equals
+    # escape infinite recursion with pydantic via inline-snapshot
     doCheck = false;
-    passthru.tests.pytest = pydantic-core.overrideAttrs { doCheck = true; };
+    passthru.tests.pytest = pydantic-core.overridePythonAttrs { doCheck = true; };
 
     nativeCheckInputs = [
       pytestCheckHook
       hypothesis
+      inline-snapshot
       pytest-timeout
       dirty-equals
+      pytest-benchmark
       pytest-mock
+      pytest-run-parallel
+      typing-inspection
     ];
 
-    disabledTests = [
-      # RecursionError: maximum recursion depth exceeded while calling a Python object
-      "test_recursive"
-    ];
-
-    disabledTestPaths = [
-      # no point in benchmarking in nixpkgs build farm
-      "tests/benchmarks"
-    ];
-
-    meta = with lib; {
-      changelog = "https://github.com/pydantic/pydantic-core/releases/tag/v${version}";
+    meta = {
+      changelog = "https://github.com/pydantic/pydantic-core/releases/tag/${src.tag}";
       description = "Core validation logic for pydantic written in rust";
       homepage = "https://github.com/pydantic/pydantic-core";
-      license = licenses.mit;
-      maintainers = pydantic.meta.maintainers;
+      license = lib.licenses.mit;
+      inherit (pydantic.meta) maintainers;
     };
   };
 in
