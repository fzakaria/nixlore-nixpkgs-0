From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nltk: 3.10.3 -> 3.10.4
Date: Sun, 22 Nov 2026 03:47:48 +0000
Message-ID: <591577.patch.96bad699f533@nixpkgs.nixlore.dev>
In-Reply-To: <591577@nixpkgs.nixlore.dev>
References: <591577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591577/commits/96bad699f533346ce623873b964b911bf89be457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nltk/nltk/compare/v3.10.3...v3.10.4

Changelog: https://github.com/nltk/nltk/blob/v3.10.4/ChangeLog
---
 pkgs/development/python-modules/nltk/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
index c155d616363c..f88794c1256c 100644
--- a/pkgs/development/python-modules/nltk/default.nix
+++ b/pkgs/development/python-modules/nltk/default.nix
@@ -20,18 +20,19 @@
   pyparsing,
   pytestCheckHook,
   pytest-mock,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "nltk";
-  version = "3.10.3";
+  version = "3.10.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nltk";
     repo = "nltk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PaMW9QNV+++Gz+OoG7m2VFn6L3vkG/Mg9ZLx9KlN19U=";
+    hash = "sha256-6/IHVEdyYkkbl/21hZlPXvuCK68fP68rVBt9j3cILKI=";
   };
 
   postPatch = ''
@@ -57,7 +58,11 @@ buildPythonPackage (finalAttrs: {
   ];
 
   preInstallCheck = ''
-    export NLTK_DATA=${
+    # nltk refuses to load resources directly from the Nix store because within
+    # the sandbox they are owned by nobody rather than root or noxbld:
+    #     Refused, writable by other accounts
+    export NLTK_DATA=$(mktemp -d)
+    cp -rL ${
       nltk.dataDir (
         d: with d; [
           averaged-perceptron-tagger-eng
@@ -93,7 +98,7 @@ buildPythonPackage (finalAttrs: {
           words
         ]
       )
-    }
+    }/. "$NLTK_DATA"
   '';
 
   nativeCheckInputs = [
@@ -104,6 +109,7 @@ buildPythonPackage (finalAttrs: {
     pytest-mock
 
     pkgs.which
+    writableTmpDirAsHomeHook
   ];
 
   disabledTestPaths = [
