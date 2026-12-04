From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] jrl-cmakemodules: fix cmakeFlags / docsCmakeFlags
Date: Fri, 04 Dec 2026 16:37:23 +0000
Message-ID: <597560.patch.1088c6e10802@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560/commits/1088c6e10802d2a0aa02ade594a701b5d23722e1
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 2c6bce70e0e2..d07bd03d6093 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -53,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "JRL_CMAKEMODULES_GENERATE_API_DOC" true)
     (lib.cmakeBool "JRL_CMAKEMODULES_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_CPPAD" true)
+    (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_CPPADCG" false) # wait for #390728
+    (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_GMP" true)
+    (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_MPFR" true)
   ];
 
   doCheck = true;
@@ -93,10 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeFeature "DOXYGEN_HTML_FORMULA_FORMAT" "svg")
       (lib.cmakeFeature "DOXYGEN_HTML_OUTPUT" "doxygen-html")
       (lib.cmakeBool "DOXYGEN_USE_MATHJAX" false)
-      (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_CPPAD" true)
-      (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_CPPADCG" false) # wait for #390728
-      (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_GMP" true)
-      (lib.cmakeBool "JRL_CMAKEMODULES_ENABLE_TEST_MPFR" true)
+      (lib.cmakeBool "BUILD_DOCUMENTATION" true)
+      (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
     ];
   };
 
