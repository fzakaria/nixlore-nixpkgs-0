From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] obliteratus: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:42 +0000
Message-ID: <583437.patch.0299e3458ca4@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/0299e3458ca4448773e94ae1a53666ed7b4374e1
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/ob/obliteratus/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ob/obliteratus/package.nix b/pkgs/by-name/ob/obliteratus/package.nix
index d3417b2f7446..6fd5b4520100 100644
--- a/pkgs/by-name/ob/obliteratus/package.nix
+++ b/pkgs/by-name/ob/obliteratus/package.nix
@@ -6,7 +6,15 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until gradio works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "obliteratus";
   version = "0.1.3";
   pyproject = true;
@@ -26,9 +34,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "wheel==0.45.1" "wheel"
   '';
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with pythonPackages; [ setuptools ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     accelerate
     bitsandbytes
     datasets
@@ -45,13 +53,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     transformers
   ];
 
-  optional-dependencies = with python3Packages; {
+  optional-dependencies = with pythonPackages; {
     spaces = [ gradio ];
   };
 
   pythonImportsCheck = [ "obliteratus" ];
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = with pythonPackages; [
     gradio
     hypothesis
     pytest-cov-stub
