From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.markitdown: 0.1.4 -> 0.1.6
Date: Fri, 29 May 2026 17:42:08 +0000
Message-ID: <525661.patch.b35a7e8ef97b@nixpkgs.nixlore.dev>
In-Reply-To: <525661@nixpkgs.nixlore.dev>
References: <525661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525661/commits/b35a7e8ef97bd71a1f09b8c402b8f489c54656d8
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.1.6 drops ffmpeg-headless, numpy, openai, pathvalidate, and puremagic
from its dependency set and adds charset-normalizer (core), pdfplumber,
azure-ai-documentintelligence, and azure-identity (optional/all extras).

azure-ai-contentunderstanding is also new in the optional set but is not
yet packaged in nixpkgs; skip it for now.

Relax mammoth (~=1.11.0 vs nixpkgs 1.12.0) and youtube-transcript-api
(~=1.0.0 vs nixpkgs 1.2.4) in pythonRelaxDeps alongside the existing
magika relaxation.

The 0.1.6 test suite adds tests/test_cu_converter.py. Its Azure imports
share one try block, so the missing azure-ai-contentunderstanding makes the
whole block fall back to stub classes, including a no-arg UserAgentPolicy.
test_nonexistent_analyzer_raises_value_error and
test_cu_registered_before_docintel patch _dependency_exc_info=None to bypass
the MissingDependencyException guard, then instantiate the converter and hit
UserAgentPolicy(user_agent=...), failing with "TypeError: UserAgentPolicy()
takes no arguments". Add both to disabledTests; runtime is unaffected (the
converter still raises MissingDependencyException without the optional extra).

Validation: nix-build -A python3Packages.markitdown
(159 passed, 2 skipped, 175 deselected).
---
 .../python-modules/markitdown/default.nix     | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
index 22ed0b7bd6f3..20fea4f4ef5c 100644
--- a/pkgs/development/python-modules/markitdown/default.nix
+++ b/pkgs/development/python-modules/markitdown/default.nix
@@ -8,21 +8,20 @@
   hatchling,
 
   # dependencies
+  azure-ai-documentintelligence,
+  azure-identity,
   beautifulsoup4,
+  charset-normalizer,
   defusedxml,
-  ffmpeg-headless,
   lxml,
   magika,
   mammoth,
   markdownify,
-  numpy,
   olefile,
-  openai,
   openpyxl,
   pandas,
-  pathvalidate,
   pdfminer-six,
-  puremagic,
+  pdfplumber,
   pydub,
   python-pptx,
   requests,
@@ -42,14 +41,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "markitdown";
-  version = "0.1.4";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "markitdown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WKA2eY8wY3SM9xZ7Cek5eUcJbO5q6eMDx2aTKfQnFvE=";
+    hash = "sha256-pLL44w2jVj5X5/TmPqSveQe/9WLj0ddDUYPoSQlz+9E=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/markitdown";
@@ -58,23 +57,24 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "magika"
+    "mammoth"
+    "youtube-transcript-api"
   ];
   dependencies = [
+    azure-ai-documentintelligence
+    azure-identity
     beautifulsoup4
+    charset-normalizer
     defusedxml
-    ffmpeg-headless
     lxml
     magika
     mammoth
     markdownify
-    numpy
     olefile
-    openai
     openpyxl
     pandas
-    pathvalidate
     pdfminer-six
-    puremagic
+    pdfplumber
     pydub
     python-pptx
     requests
@@ -98,6 +98,11 @@ buildPythonPackage (finalAttrs: {
     "test_module_vectors"
     "test_cli_vectors"
     "test_module_misc"
+
+    # Require optional azure-ai-contentunderstanding, unavailable in nixpkgs.
+    # The fallback stubs hit `UserAgentPolicy() takes no arguments`.
+    "test_nonexistent_analyzer_raises_value_error"
+    "test_cu_registered_before_docintel"
   ];
 
   passthru.updateScript = gitUpdater { };
