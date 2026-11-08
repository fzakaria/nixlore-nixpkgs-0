From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] blint: 3.0.5 -> 4.0.1
Date: Sun, 08 Nov 2026 11:30:12 +0000
Message-ID: <584909.patch.1acebcfbb1a7@nixpkgs.nixlore.dev>
In-Reply-To: <584909@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909/commits/1acebcfbb1a7eb7d5be3bb7b5720c622c9879ead
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/owasp-dep-scan/blint/releases/tag/v4.0.1
Diff: https://github.com/owasp-dep-scan/blint/compare/v3.0.5...v4.0.1
---
 pkgs/by-name/bl/blint/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 49ea14e4ea1a..45f90806d528 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
@@ -8,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "blint";
-  version = "3.0.5";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "blint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RloxQlnhl4zCto6QO09UZs+29QRCpL0/PJCzYrVi8ng=";
+    hash = "sha256-bNPJjH3L0r4KXrKA4nVhykRe3arKCxPZVYtPvKVwR60=";
   };
 
   build-system = [
@@ -23,7 +24,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3Packages; [
-    pyyaml
+    apkinspector
     appdirs
     apsw
     ar
@@ -31,17 +32,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
     defusedxml
     email-validator
     lief
+    multi-demangle
     oras
     orjson
     packageurl-python
     pydantic
+    pyyaml
     rich
     symbolic
+    wasm-tools
   ];
 
   pythonRelaxDeps = [
     "apsw"
-    "symbolic"
   ];
 
   pythonImportsCheck = [
@@ -54,9 +57,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # only runs on windows and fails, obviously
   disabledTests = [
+    # only runs on windows and fails, obviously
     "test_demangle"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # `/bin/ls` and `/usr/lib/libgmalloc.dylib` are not available when testing
+    # inside the sandbox
+    "test_macho_metadata_exposes_filetype"
+
+    # The test expects Apple's `strip`, whereas in Nixpkgs it's `llvm-strip`,
+    # so the results differ and it fails
+    "test_universal_binary_attributes_properties_per_slice"
   ];
 
   passthru.tests = { inherit (nixosTests) blint; };
