From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] user-scanner: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:46 +0000
Message-ID: <583437.patch.fc79ed5dadd4@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/fc79ed5dadd4220c474674d8a3c06f1ce88569c9
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/us/user-scanner/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/us/user-scanner/package.nix b/pkgs/by-name/us/user-scanner/package.nix
index 3df38582d538..bffe60ce40ea 100644
--- a/pkgs/by-name/us/user-scanner/package.nix
+++ b/pkgs/by-name/us/user-scanner/package.nix
@@ -6,7 +6,15 @@
   versionCheckHook,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until user-scanner works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "user-scanner";
   version = "1.5.2";
   pyproject = true;
@@ -20,9 +28,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-Jg40VMWEL7dW67M45S35phiVHygZUxcM9CmIT7WWdDY=";
   };
 
-  build-system = with python3Packages; [ flit-core ];
+  build-system = with pythonPackages; [ flit-core ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     colorama
     curl-cffi
     httpx
@@ -30,7 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     socksio
   ];
 
-  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+  nativeCheckInputs = with pythonPackages; [ pytestCheckHook ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
