From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.opentypespec: switch to fetchFromGitHub
Date: Thu, 27 Aug 2026 07:36:01 +0000
Message-ID: <556944.patch.fb932a7879e1@nixpkgs.nixlore.dev>
In-Reply-To: <556944@nixpkgs.nixlore.dev>
References: <556944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556944/commits/fb932a7879e1851ab17276ed17d2a848d8d957a5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentypespec/default.nix        | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/opentypespec/default.nix b/pkgs/development/python-modules/opentypespec/default.nix
index d7577f1fafa8..19ede7cc71ea 100644
--- a/pkgs/development/python-modules/opentypespec/default.nix
+++ b/pkgs/development/python-modules/opentypespec/default.nix
@@ -1,13 +1,13 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   unittestCheckHook,
+  fetchFromGitHub,
   setuptools-scm,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "opentypespec";
   version = "1.9.2";
   pyproject = true;
@@ -17,9 +17,11 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5j89rMDKxGLLoN88/T7+e0xE8/eOmKN3eDpWxekJGiQ=";
+  src = fetchFromGitHub {
+    owner = "simoncozens";
+    repo = "opentypespec-py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TTZZZVtIFMJNeC1R2pvE1dcCEx+U7mBtLq+kBDkI6+Q=";
   };
 
   nativeCheckInputs = [ unittestCheckHook ];
@@ -35,4 +37,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ danc86 ];
   };
-}
+})
