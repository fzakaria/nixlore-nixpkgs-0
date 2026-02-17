From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.argostranslate: 0.9.6 -> 1.11.0
Date: Tue, 17 Feb 2026 19:13:20 +0000
Message-ID: <491472.patch.aedce9b96647@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472/commits/aedce9b96647768924af1d4ab050514228da9e16
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Add a dependency on spacy, introduced in 1.10.0 [1].
2. Add a dependency on minisbd, introduced in 1.11.0 [2].

[1] https://github.com/argosopentech/argos-translate/pull/430
[2] https://github.com/argosopentech/argos-translate/pull/510

foo
---
 .../python-modules/argostranslate/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
index cbaa4d5a578a..ad0f7c4d848e 100644
--- a/pkgs/development/python-modules/argostranslate/default.nix
+++ b/pkgs/development/python-modules/argostranslate/default.nix
@@ -7,8 +7,10 @@
   # dependencies
   ctranslate2,
   ctranslate2-cpp,
+  minisbd,
   sacremoses,
   sentencepiece,
+  spacy,
   stanza,
   # tests
   pytestCheckHook,
@@ -25,22 +27,24 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "argostranslate";
-  version = "1.9.6";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "argosopentech";
     repo = "argos-translate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OFF2DAcuRwEJxZebgRq5Ukb/TaNsP/rsO7BUAcD+lz8=";
+    hash = "sha256-8uzWS0YZEteeLTYAp9qpnnJhxyhxbWkKt1krqe/RF4M=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     ctranslate2OneDNN
+    minisbd
     sacremoses
     sentencepiece
+    spacy
     stanza
   ];
 
@@ -51,7 +55,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "stanza"
-    "sentencepiece"
   ];
 
   pythonImportsCheck = [
