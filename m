From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textstat: 0.7.12 -> 0.7.13
Date: Tue, 03 Mar 2026 00:30:37 +0000
Message-ID: <496030.patch.eaf3880fb446@nixpkgs.nixlore.dev>
In-Reply-To: <496030@nixpkgs.nixlore.dev>
References: <496030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496030/commits/eaf3880fb446f5661b67241d5ab405e2058f6e87
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textstat/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
index 43ac80efacaa..ff1422a56320 100644
--- a/pkgs/development/python-modules/textstat/default.nix
+++ b/pkgs/development/python-modules/textstat/default.nix
@@ -2,14 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  cmudict,
+  nltk,
   setuptools,
   pyphen,
   pytestCheckHook,
   pytest,
 }:
 buildPythonPackage rec {
-  version = "0.7.12";
+  version = "0.7.13";
   pname = "textstat";
   pyproject = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "textstat";
     repo = "textstat";
     tag = version;
-    hash = "sha256-HOYeWpyWPLUEwnj21WfMNmIg9x+jQUtY1o+Sl5zJRq4=";
+    hash = "sha256-VMWwhwyGMFaKNLHoDG3gw1/jzSYCDBH3Yq4pE4JZTTo=";
   };
 
   build-system = [
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   dependencies = [
     setuptools
     pyphen
-    cmudict
+    nltk
   ];
 
   pythonImportsCheck = [
@@ -43,6 +43,8 @@ buildPythonPackage rec {
     "tests/"
   ];
 
+  NLTK_DATA = nltk.data.cmudict;
+
   meta = {
     description = "Python package to calculate readability statistics of a text object";
     homepage = "https://textstat.org";
