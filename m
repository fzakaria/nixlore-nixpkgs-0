From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imapclient: 3.1.0 -> 4.0.1
Date: Fri, 11 Sep 2026 16:36:55 +0000
Message-ID: <562335.patch.5d390f4aad82@nixpkgs.nixlore.dev>
In-Reply-To: <562335@nixpkgs.nixlore.dev>
References: <562335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562335/commits/5d390f4aad8260a6e17e9f5a2fc281af66a8e7bd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mjs/imapclient/compare/3.1.0...4.0.1

Changelog: https://github.com/mjs/imapclient/releases/tag/4.0.0
           https://github.com/mjs/imapclient/releases/tag/4.0.1
---
 .../python-modules/imapclient/default.nix      | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/imapclient/default.nix b/pkgs/development/python-modules/imapclient/default.nix
index 5e3aa2bc0635..5288b5366ef3 100644
--- a/pkgs/development/python-modules/imapclient/default.nix
+++ b/pkgs/development/python-modules/imapclient/default.nix
@@ -2,24 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  six,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "imapclient";
-  version = "3.1.0";
-
-  format = "setuptools";
+  version = "4.0.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjs";
     repo = "imapclient";
-    tag = version;
-    hash = "sha256-J+pB+jXAoZItvaR8o+97sETFYxWj+uslmvsAe/Q0Gzc=";
+    tag = finalAttrs.version;
+    hash = "sha256-FqQfHO1kVdX5AreQichJYCMzXRRLzVJRYm/t9RouAxw=";
   };
 
-  propagatedBuildInputs = [ six ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -32,6 +31,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/mjs/imapclient/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://imapclient.readthedocs.io";
     description = "Easy-to-use, Pythonic and complete IMAP client library";
     license = lib.licenses.bsd3;
@@ -40,4 +40,4 @@ buildPythonPackage rec {
       dotlambda
     ];
   };
-}
+})
