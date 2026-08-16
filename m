From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.pyoxigraph: 0.5.5 -> 0.5.9
Date: Sun, 16 Aug 2026 22:53:44 +0000
Message-ID: <553463.patch.cc187527c231@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/cc187527c23197905492e13d30e925f6796b82e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oxigraph/oxigraph/compare/v0.5.5...v0.5.9

Changelog: https://github.com/oxigraph/oxigraph/releases/tag/v0.5.9
---
 .../python-modules/pyoxigraph/default.nix     | 47 ++++++++++---------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/pyoxigraph/default.nix b/pkgs/development/python-modules/pyoxigraph/default.nix
index adb701b53cc1..899d5aa65965 100644
--- a/pkgs/development/python-modules/pyoxigraph/default.nix
+++ b/pkgs/development/python-modules/pyoxigraph/default.nix
@@ -1,37 +1,49 @@
 {
+  lib,
   stdenv,
   apple-sdk_15,
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
   pkg-config,
   pytestCheckHook,
   rustPlatform,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "pyoxigraph";
   pyproject = true;
-  version = "0.5.5";
+  version = "0.5.9";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "oxigraph";
     repo = "oxigraph";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Sg4C9NW2grrlLFY2mDGOdsucX7cdT2028erJL8xaqLE=";
+    hash = "sha256-I5NI1IoK+FPCmUUcLdyzBao7tuB8XIycPYQ6slYCtJc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-fR3s3RSYlpUVqsPOyPwZaCjTSNWoOYwFDBzcYxTE8kY=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-QMbhtKoVa1fN6BQwAZfPelxCV5MCqodqpN7qHJs70KE=";
   };
 
   buildAndTestSubdir = "python";
 
-  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
   ];
 
+  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyoxigraph" ];
+
   disabledTests = [
     "test_update_load"
   ];
@@ -44,24 +56,15 @@ buildPythonPackage rec {
     "oxrocksdb-sys/rocksdb/tools"
   ];
 
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-    rustPlatform.cargoSetupHook
-    rustPlatform.maturinBuildHook
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-  pythonImportsCheck = [ "pyoxigraph" ];
-
   meta = {
-    homepage = "https://github.com/oxigraph/oxigraph";
     description = "SPARQL graph database";
-    maintainers = with lib.maintainers; [ dadada ];
+    homepage = "https://github.com/oxigraph/oxigraph";
+    changelog = "https://github.com/oxigraph/oxigraph/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       asl20
       mit
     ];
+    maintainers = with lib.maintainers; [ dadada ];
     platforms = lib.platforms.unix;
   };
-}
+})
