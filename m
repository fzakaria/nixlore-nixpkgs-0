From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.extract-msg: 0.56.1 -> 0.57.0
Date: Sun, 25 Oct 2026 12:10:31 +0000
Message-ID: <578777.patch.5bc665a86544@nixpkgs.nixlore.dev>
In-Reply-To: <578777@nixpkgs.nixlore.dev>
References: <578777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578777/commits/5bc665a86544c9c774086fb9f514d59272c947af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TeamMsgExtractor/msg-extractor/compare/v0.56.1...v0.57.0

Changelog: https://github.com/TeamMsgExtractor/msg-extractor/blob/v0.57.0/CHANGELOG.md
---
 .../python-modules/extract-msg/default.nix    | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
index 54a7edabff23..0fa25059e57d 100644
--- a/pkgs/development/python-modules/extract-msg/default.nix
+++ b/pkgs/development/python-modules/extract-msg/default.nix
@@ -1,34 +1,29 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
   beautifulsoup4,
+  buildPythonPackage,
   compressed-rtf,
   ebcdic,
+  fetchFromGitHub,
   olefile,
+  pypdf,
+  pytestCheckHook,
   red-black-tree-mod,
   rtfde,
+  setuptools,
   tzlocal,
-
-  # tests
-  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "extract-msg";
-  version = "0.56.1";
+  version = "0.57.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TeamMsgExtractor";
     repo = "msg-extractor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9d4eu7fJyQBQ3XhPK7O16YIBha2YwaP8AvYh/6A2AYo=";
+    hash = "sha256-CAj6plqIdMh5iUv9Hf/slZBu0A3B4gB9U/s3JnIv/0A=";
   };
 
   pythonRelaxDeps = [
@@ -48,7 +43,10 @@ buildPythonPackage (finalAttrs: {
     tzlocal
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pypdf
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "extract_msg" ];
 
