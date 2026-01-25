From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aws-encryption-sdk-cli: 4.2.0 -> 4.3.0
Date: Sun, 25 Jan 2026 22:31:08 +0000
Message-ID: <483789.patch.b596562eab84@nixpkgs.nixlore.dev>
In-Reply-To: <483789@nixpkgs.nixlore.dev>
References: <483789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483789/commits/b596562eab846ca0f6a19a76aeb4463bd21fcb57
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-encryption-sdk-cli/compare/v4.2.0...v4.3.0
---
 .../aw/aws-encryption-sdk-cli/package.nix     | 36 +++++--------------
 1 file changed, 9 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
index b5a07237c8b9..81120245a6dd 100644
--- a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
+++ b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
@@ -3,46 +3,28 @@
   aws-encryption-sdk-cli,
   fetchPypi,
   nix-update-script,
-  python3,
+  python3Packages,
   testers,
 }:
 
-let
-  localPython = python3.override {
-    self = localPython;
-    packageOverrides = final: prev: {
-      urllib3 = prev.urllib3.overridePythonAttrs (prev: rec {
-        version = "1.26.18";
-        build-system = with final; [
-          setuptools
-        ];
-        postPatch = null;
-        src = prev.src.override {
-          inherit version;
-          hash = "sha256-+OzBu6VmdBNFfFKauVW/jGe0XbeZ0VkGYmFxnjKFgKA=";
-        };
-      });
-    };
-  };
-in
-
-localPython.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "aws-encryption-sdk-cli";
-  version = "4.2.0";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-gORrscY+Bgmz2FrKdSBd56jP0yuEklytMeA3wr8tTZU=";
+    inherit version;
+    pname = "aws_encryption_sdk_cli";
+    hash = "sha256-FfLgR7gocZ0cLV7bxqvKNI+Fs7kQF0XhR3zf6tHXwOE=";
   };
 
   pythonRelaxDeps = [ "aws-encryption-sdk" ];
 
-  build-system = with localPython.pkgs; [
+  build-system = with python3Packages; [
     setuptools
   ];
 
-  dependencies = with localPython.pkgs; [
+  dependencies = with python3Packages; [
     attrs
     aws-encryption-sdk
     base64io
@@ -52,7 +34,7 @@ localPython.pkgs.buildPythonApplication rec {
 
   doCheck = true;
 
-  nativeCheckInputs = with localPython.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     mock
     pytest-mock
     pytest7CheckHook
