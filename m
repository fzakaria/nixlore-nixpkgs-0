From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.charset-normalizer: build with cython
Date: Sat, 21 Nov 2026 22:09:17 +0000
Message-ID: <591501.patch.829abeda9f11@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/829abeda9f1109edcdb40f6e15277cd544a3583d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/charset-normalizer/default.nix   | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index cb280c55f552..49752d98aed2 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -1,16 +1,12 @@
 {
   lib,
-  stdenv,
   aiohttp,
   buildPythonPackage,
+  cython,
   fetchFromGitHub,
-  isPyPy,
-  ast-serialize,
-  mypy,
   pytestCheckHook,
   requests,
   setuptools,
-  withMypyc ? !isPyPy && !stdenv.hostPlatform.isStatic,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -31,14 +27,11 @@ buildPythonPackage (finalAttrs: {
   '';
 
   build-system = [
+    cython
     setuptools
-  ]
-  ++ lib.optionals withMypyc [
-    ast-serialize
-    mypy
   ];
 
-  env.CHARSET_NORMALIZER_USE_MYPYC = lib.optionalString withMypyc "1";
+  env.CHARSET_NORMALIZER_USE_CYTHON = "1";
 
   nativeCheckInputs = [ pytestCheckHook ];
 
