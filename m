From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jrl-cmakemodules: add missing openmp checkInputs
Date: Sun, 06 Sep 2026 08:46:13 +0000
Message-ID: <560467.patch.dfa7f658e9b4@nixpkgs.nixlore.dev>
In-Reply-To: <560467@nixpkgs.nixlore.dev>
References: <560467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560467/commits/dfa7f658e9b455a2446404f079a54c9eac8aa7d1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index a7a106e1ff74..b759131a6b94 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -18,6 +18,7 @@
   catch2_3,
   cppad,
   gmp,
+  llvmPackages,
   matio,
   mpfr,
   python3Packages,
@@ -65,6 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pytest
     simde
     suitesparse
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    # Otherwise `FindCHOLMOD` fails
+    # Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES)
+    llvmPackages.openmp
   ];
 
   passthru = {
