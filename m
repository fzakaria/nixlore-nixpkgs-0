From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.transformers: 5.1.0 -> 5.2.0
Date: Tue, 17 Feb 2026 21:56:55 +0000
Message-ID: <491523.patch.92a736cee909@nixpkgs.nixlore.dev>
In-Reply-To: <491523@nixpkgs.nixlore.dev>
References: <491523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491523/commits/92a736cee909c0018ce7b86cccf8252c2b6c12cc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/transformers/compare/v5.1.0...v5.2.0

Changelog: https://github.com/huggingface/transformers/releases/tag/v5.2.0
---
 .../python-modules/transformers/default.nix           | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 1efce3f23db1..c22751f5d4f0 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -7,10 +7,8 @@
   setuptools,
 
   # dependencies
-  filelock,
   huggingface-hub,
   numpy,
-  protobuf,
   packaging,
   pyyaml,
   regex,
@@ -73,6 +71,7 @@
   num2words,
   # sentencepiece
   sentencepiece,
+  protobuf,
   # tiktoken
   tiktoken,
   blobfile,
@@ -94,20 +93,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.1.0";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DMm85M47hMWhqbwY3k3F5nbkbctM23K6wnmIUa2O43g=";
+    hash = "sha256-vus4Y+1QXUNqwBO1ZK0gWd+sJBPwrqWW7O2sn0EBvno=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    filelock
     huggingface-hub
     numpy
     packaging
@@ -165,7 +163,6 @@ buildPythonPackage (finalAttrs: {
       librosa
       # pyctcdecode
       phonemizer
-      # kenlm
     ];
     vision = [
       torchvision
@@ -183,7 +180,7 @@ buildPythonPackage (finalAttrs: {
       blobfile
     ];
     mistral-common = [ mistral-common ] ++ mistral-common.optional-dependencies.image;
-    chat_template = [
+    chat-template = [
       jinja2
       jmespath
     ];
