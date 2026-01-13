From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.abjad: 3.28 -> 3.31
Date: Tue, 13 Jan 2026 01:13:39 +0000
Message-ID: <479541.patch.ce45b51aa4ec@nixpkgs.nixlore.dev>
In-Reply-To: <479541@nixpkgs.nixlore.dev>
References: <479541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479541/commits/ce45b51aa4ec83250e4b4164438c4469b2d1504b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/abjad/default.nix          | 52 ++++++++++---------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/abjad/default.nix b/pkgs/development/python-modules/abjad/default.nix
index 4f89767c1b7a..53c8a8a5f338 100644
--- a/pkgs/development/python-modules/abjad/default.nix
+++ b/pkgs/development/python-modules/abjad/default.nix
@@ -1,32 +1,35 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
   ply,
   roman,
   uqbar,
-  pythonOlder,
-  pythonAtLeast,
   pytestCheckHook,
   lilypond,
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "abjad";
-  version = "3.28";
-  format = "setuptools";
-
-  # see issue upstream indicating Python 3.12 support will come
-  # with version 3.20: https://github.com/Abjad/abjad/issues/1574
-  disabled = pythonOlder "3.10" || pythonAtLeast "3.12";
+  version = "3.31";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-J4LPOSz34GvDRwpCG8yt4LAqt+dhDrfG/W451bZRpgk=";
+  src = fetchFromGitHub {
+    owner = "Abjad";
+    repo = "abjad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2Nwq/NNQshGHvFkmLBYXgv97++h86kmoOCPKnYElnu4=";
   };
 
-  propagatedBuildInputs = [
+  # uses python 3.13 function generic syntax
+  disabled = pythonOlder "3.13";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     ply
     roman
     uqbar
@@ -35,21 +38,20 @@ buildPythonPackage rec {
 
   buildInputs = [ lilypond ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
   postPatch = ''
-    substituteInPlace abjad/io.py \
-      --replace-fail 'lilypond_path = self.get_lilypond_path()' \
-                'lilypond_path = "${lilypond}/bin/lilypond"'
-    # general invocations of binary for IO purposes
-
-    substituteInPlace abjad/configuration.py \
-      --replace-fail '["lilypond"' '["${lilypond}/bin/lilypond"'
-    # get_lilypond_version_string
+    substituteInPlace source/abjad/configuration.py \
+      --replace-fail '["lilypond"' '["${lib.getExe lilypond}"' \
+      --replace-fail '"default": "lilypond",' '"default": "${lib.getExe lilypond}",'
   '';
 
   pythonImportsCheck = [ "abjad" ];
 
+  preCheck = ''
+    rm -rf source # this causes some pycache issues
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     description = "GNU LilyPond wrapper for Python";
     longDescription = ''
@@ -66,4 +68,4 @@ buildPythonPackage rec {
     changelog = "https://abjad.github.io/appendices/changes.html";
     maintainers = [ lib.maintainers.davisrichard437 ];
   };
-}
+})
