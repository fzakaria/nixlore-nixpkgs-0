From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apksigcopier: update apksigcopier to use python3Packages and fix version references
Date: Thu, 05 Feb 2026 17:14:23 +0000
Message-ID: <487354.patch.47eac8d33c30@nixpkgs.nixlore.dev>
In-Reply-To: <487354@nixpkgs.nixlore.dev>
References: <487354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487354/commits/47eac8d33c304d1e1b268a1405ab71951cf71f65
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apksigcopier/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ap/apksigcopier/package.nix b/pkgs/by-name/ap/apksigcopier/package.nix
index cd8aafdff6d3..114ba5ebe86c 100644
--- a/pkgs/by-name/ap/apksigcopier/package.nix
+++ b/pkgs/by-name/ap/apksigcopier/package.nix
@@ -5,10 +5,10 @@
   fetchFromGitHub,
   installShellFiles,
   pandoc,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "apksigcopier";
   version = "1.1.1";
   pyproject = true;
@@ -16,8 +16,8 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "obfusk";
     repo = "apksigcopier";
-    tag = "v${version}";
-    sha256 = "sha256-VuwSaoTv5qq1jKwgBTKd1y9RKUzz89n86Z4UBv7Q51o=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VuwSaoTv5qq1jKwgBTKd1y9RKUzz89n86Z4UBv7Q51o=";
   };
 
   nativeBuildInputs = [
@@ -25,11 +25,11 @@ python3.pkgs.buildPythonApplication rec {
     pandoc
   ];
 
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     setuptools
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     click
   ];
 
@@ -46,18 +46,18 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   postBuild = ''
-    make ${pname}.1
+    make apksigcopier.1
   '';
 
   postInstall = ''
-    installManPage ${pname}.1
+    installManPage apksigcopier.1
   '';
 
   doInstallCheck = true;
 
   installCheckPhase = ''
     runHook preInstallCheck
-    $out/bin/apksigcopier --version | grep "${version}"
+    $out/bin/apksigcopier --version | grep "${finalAttrs.version}"
     runHook postInstallCheck
   '';
 
@@ -79,4 +79,4 @@ python3.pkgs.buildPythonApplication rec {
     license = with lib.licenses; [ gpl3Plus ];
     maintainers = with lib.maintainers; [ obfusk ];
   };
-}
+})
