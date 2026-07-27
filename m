From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/48] python3Packages.pycparser: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:42:41 +0000
Message-ID: <546248.patch.86a69a71205e@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/86a69a71205eeade891395524a37f21480119f5c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pycparser/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
index 2e369960993c..7b0b32375b25 100644
--- a/pkgs/development/python-modules/pycparser/default.nix
+++ b/pkgs/development/python-modules/pycparser/default.nix
@@ -8,7 +8,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pycparser";
   version = "3.00";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "eliben";
     repo = "pycparser";
-    tag = "release_v${version}";
+    tag = "release_v${finalAttrs.version}";
     hash = "sha256-6eKc+p3xLyRPo3oCWP/dbMpHlkBXLy8XiGR0gTEHI2E=";
   };
 
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     substituteInPlace examples/using_gcc_E_libc.py \
       --replace-fail "'gcc'" "'${stdenv.cc.targetPrefix}cc'"
   '';
-  unittestFlagsArray = [
+  unittestFlags = [
     "-s"
     "tests"
   ];
@@ -39,11 +39,13 @@ buildPythonPackage rec {
     rev-prefix = "release_v";
   };
 
+  __structuredAttrs = true;
+
   meta = {
-    changelog = "https://github.com/eliben/pycparser/releases/tag/${src.tag}";
+    changelog = "https://github.com/eliben/pycparser/releases/tag/${finalAttrs.src.tag}";
     description = "C parser in Python";
     homepage = "https://github.com/eliben/pycparser";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
