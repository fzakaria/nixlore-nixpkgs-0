From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.translatehtml: 1.5.2 -> 1.5.3; modernize
Date: Tue, 24 Mar 2026 17:58:55 +0000
Message-ID: <503110.patch.58e85c8af610@nixpkgs.nixlore.dev>
In-Reply-To: <503110@nixpkgs.nixlore.dev>
References: <503110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503110/commits/58e85c8af610dbe301662e461155d9156def69e1
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the package update, this commit:

1. Switches to fetching from GitHub. This is the first version released
on GitHub, otherwise I'd switch to GitHub in a separate commit.
2. Uses the modern pyproject python builder.
3. Removes the recursive attribute set.
---
 .../python-modules/translatehtml/default.nix  | 49 +++++++------------
 1 file changed, 18 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/translatehtml/default.nix b/pkgs/development/python-modules/translatehtml/default.nix
index 3ae69fd354e1..efb5d2fb93b1 100644
--- a/pkgs/development/python-modules/translatehtml/default.nix
+++ b/pkgs/development/python-modules/translatehtml/default.nix
@@ -1,49 +1,36 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  fetchpatch,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  setuptools,
   argostranslate,
   beautifulsoup4,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "translatehtml";
-  version = "1.5.2";
-
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "6b30ceb8b6f174917e2660caf2d2ccbaa71d8d24c815316edf56b061d678820d";
+  version = "1.5.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "argosopentech";
+    repo = "translate-html";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A94N/nfYSVwi0M3SpNFqlXrRNOCpIi9agOCAlH66QcI=";
   };
 
-  patches = [
-    # https://github.com/argosopentech/translate-html/pull/15
-    (fetchpatch {
-      url = "https://github.com/argosopentech/translate-html/commit/b1c2d210ec1b5fcd0eb79f578bdb5d3ed5c9963a.patch";
-      hash = "sha256-U65vVuRodMS32Aw6PZlLwaCos51P5B88n5hDgJNMZXU=";
-    })
-  ];
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "beautifulsoup4" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     argostranslate
     beautifulsoup4
   ];
 
-  postPatch = ''
-    ln -s */requires.txt requirements.txt
-
-    substituteInPlace requirements.txt  \
-      --replace "==" ">="
-  '';
-
-  # required for import check to work (argostranslate)
-  env.HOME = "/tmp";
-
   pythonImportsCheck = [ "translatehtml" ];
-
-  doCheck = false; # no tests
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = {
     description = "Translate HTML using Beautiful Soup and Argos Translate";
@@ -51,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ misuzu ];
   };
-}
+})
