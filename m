From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jrl-cmakemodules: 2.2.4 -> 2.3.0
Date: Tue, 11 Aug 2026 11:24:16 +0000
Message-ID: <551441.patch.3be4cb818059@nixpkgs.nixlore.dev>
In-Reply-To: <551441@nixpkgs.nixlore.dev>
References: <551441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551441/commits/3be4cb8180598e0e410b348a913c88ac97d62941
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jrl-umi3218/jrl-cmakemodules/compare/v2.2.4...v2.3.0

Changelog: https://github.com/jrl-umi3218/jrl-cmakemodules/releases/tag/v2.3.0
---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 4c4c8969b506..a7a106e1ff74 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -16,7 +16,10 @@
 
   # tests
   catch2_3,
+  cppad,
+  gmp,
   matio,
+  mpfr,
   python3Packages,
   simde,
   suitesparse,
@@ -32,13 +35,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jrl-cmakemodules";
-  version = "2.2.4";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ty6PSQfIQK9jE9gaop2Rc+4uT0dG42A90+yU3pViLI0=";
+    hash = "sha256-PjEE/JIb6gegW5fqKiFgN0th8Fi58Pe0u5qrdIz2Rm8=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -52,7 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkInputs = [
     catch2_3
+    cppad
+    gmp
     matio
+    mpfr
     python3Packages.boost
     python3Packages.nanobind
     python3Packages.numpy
@@ -78,6 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeFeature "DOXYGEN_HTML_FORMULA_FORMAT" "svg")
       (lib.cmakeFeature "DOXYGEN_HTML_OUTPUT" "doxygen-html")
       (lib.cmakeBool "DOXYGEN_USE_MATHJAX" false)
+      (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_CPPAD" true)
+      (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_CPPADCG" false) # wait for #390728
+      (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_GMP" true)
+      (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_MPFR" true)
     ];
   };
 
