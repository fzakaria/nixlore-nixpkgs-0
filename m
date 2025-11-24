From: "Damien Wilson" <damien@absurd.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] localstack: cleanup
Date: Mon, 24 Nov 2025 21:12:31 +0000
Message-ID: <464702.patch.6ccee649739e@nixpkgs.nixlore.dev>
In-Reply-To: <464702@nixpkgs.nixlore.dev>
References: <464702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464702/commits/6ccee649739ed6e0fca7f3d493f48cc98948cd68
X-GitHub-Login: damien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localstack/package.nix | 36 ++++++++++++++++++++------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
index 9cfb50f3abdb..e088232e6e16 100644
--- a/pkgs/by-name/lo/localstack/package.nix
+++ b/pkgs/by-name/lo/localstack/package.nix
@@ -1,10 +1,14 @@
 {
-  lib,
-  python3,
   fetchFromGitHub,
+  lib,
+  localstack,
+  nix-update-script,
+  python3Packages,
+  testers,
+  writableTmpDirAsHomeHook,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication rec {
   pname = "localstack";
   version = "4.12.0";
   pyproject = true;
@@ -16,12 +20,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-k5aIdfWm3Tvl/J0s1l0gTXJqnb4j5doJdIIaLLOJXg4=";
   };
 
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python3Packages; [
     apispec
     asn1crypto
     boto3
@@ -48,13 +52,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "localstack" ];
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   # Test suite requires boto, which has been removed from nixpkgs
   # Just do minimal test, buildPythonPackage maps checkPhase
   # to installCheckPhase, so we can test that entrypoint point works.
   checkPhase = ''
     runHook preCheck
 
-    export HOME=$(mktemp -d)
     $out/bin/localstack --version
 
     runHook postCheck
@@ -66,11 +73,24 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     rm $out/nix-support/propagated-build-inputs
   '';
 
-  meta = {
+  passthru = {
+    updateScript = nix-update-script { };
+
+    # Localstack uses a framework called Plux to do all kinds of dynamic code loading.
+    # We'll encounter build errors when it attempts to set up cache directories in the
+    # sandboxed build/test environment unless we set `XDG_CACHE_HOME` to a writable dir.
+    tests.version = testers.testVersion {
+      package = localstack;
+      command = "XDG_CACHE_HOME=$TMPDIR localstack --version";
+      inherit version;
+    };
+  };
+
+  meta = with lib; {
     description = "Fully functional local Cloud stack";
     homepage = "https://github.com/localstack/localstack";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ damien ];
+    maintainers = with maintainers; [ damien ];
     mainProgram = "localstack";
   };
 })
