From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.textstat: cleanup
Date: Sun, 26 Jul 2026 11:28:39 +0000
Message-ID: <545920.patch.8314348fb47f@nixpkgs.nixlore.dev>
In-Reply-To: <545920@nixpkgs.nixlore.dev>
References: <545920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545920/commits/8314348fb47f5f2c8171dcae8876f6665a7363bd
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textstat/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
index 873e2c9c2125..2418ce57abc5 100644
--- a/pkgs/development/python-modules/textstat/default.nix
+++ b/pkgs/development/python-modules/textstat/default.nix
@@ -6,7 +6,6 @@
   setuptools,
   pyphen,
   pytestCheckHook,
-  pytest,
 }:
 buildPythonPackage (finalAttrs: {
   version = "0.7.13";
@@ -34,11 +33,9 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest
   ];
 
   dependencies = [
-    setuptools
     pyphen
     nltk
   ];
@@ -47,10 +44,6 @@ buildPythonPackage (finalAttrs: {
     "textstat"
   ];
 
-  enabledTestPaths = [
-    "tests/"
-  ];
-
   env.NLTK_DATA = nltk.data.cmudict;
 
   meta = {
