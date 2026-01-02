From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: 2.36.1 -> 2.36.2
Date: Fri, 02 Jan 2026 21:22:15 +0000
Message-ID: <476374.patch.1cf49cec74c4@nixpkgs.nixlore.dev>
In-Reply-To: <476374@nixpkgs.nixlore.dev>
References: <476374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476374/commits/1cf49cec74c4cb3933800823c03352bc42560bcc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pymc-devs/pytensor/compare/rel-2.36.1...rel-2.36.2

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-2.36.2
---
 .../python-modules/pytensor/default.nix            | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 923b148212f9..38e8c53c0d93 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   setuptools,
@@ -34,7 +33,7 @@
 
 buildPythonPackage rec {
   pname = "pytensor";
-  version = "2.36.1";
+  version = "2.36.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -44,18 +43,9 @@ buildPythonPackage rec {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${src.tag})"/' $out/pytensor/_version.py
     '';
-    hash = "sha256-rXLtrkuwmEe5+64Aao490VqD96LJ37/mxekWOzWRMlw=";
+    hash = "sha256-v6C3LL7ws+K7STqmd4j7/jNnMnnAmEUHzTHKv4446LU=";
   };
 
-  patches = [
-    # https://github.com/pymc-devs/pytensor/pull/1805
-    (fetchpatch {
-      name = "fix-test-tri-nonconcrete-jax-compatibility.patch";
-      url = "https://github.com/pymc-devs/pytensor/commit/86310f074267e24d1b3b99ecf3d9cc0b593b170d.patch";
-      hash = "sha256-KRywJLixmdDJ1GGYsd5Twjiwgce0ZFxUidhTgM6Obmg=";
-    })
-  ];
-
   build-system = [
     setuptools
     cython
