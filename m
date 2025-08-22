From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python313Packages.fugashi: refactor
Date: Fri, 22 Aug 2025 22:44:40 +0000
Message-ID: <436007.patch.670aba8ce0b6@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/670aba8ce0b66ab7d931b907d67cc3ddf7571749
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fugashi/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
index 9dbedb074378..b2e5997ace6b 100644
--- a/pkgs/development/python-modules/fugashi/default.nix
+++ b/pkgs/development/python-modules/fugashi/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  pythonOlder,
   pytestCheckHook,
   buildPythonPackage,
   cython,
@@ -15,8 +14,7 @@
 buildPythonPackage rec {
   pname = "fugashi";
   version = "1.5.1";
-  format = "pyproject";
-  disabled = pythonOlder "3.9";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "polm";
@@ -30,7 +28,7 @@ buildPythonPackage rec {
       --replace-fail "Cython~=3.0.11" "Cython"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     mecab
     setuptools-scm
@@ -56,7 +54,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Cython MeCab wrapper for fast, pythonic Japanese tokenization and morphological analysis";
     homepage = "https://github.com/polm/fugashi";
-    changelog = "https://github.com/polm/fugashi/releases/tag/${version}";
+    changelog = "https://github.com/polm/fugashi/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ laurent-f1z1 ];
   };
