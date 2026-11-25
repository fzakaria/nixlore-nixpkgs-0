From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.lambdapi:_3.0.0_=E2=86=92_4.0.0?=
Date: Wed, 25 Nov 2026 13:16:55 +0000
Message-ID: <593059.patch.3af163d7cc45@nixpkgs.nixlore.dev>
In-Reply-To: <593059@nixpkgs.nixlore.dev>
References: <593059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593059/commits/3af163d7cc45a485d3007c9b77633ce8dcaeb669
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32da8976546982b22a79dd7de3778a7938bc9f7a)
---
 .../ocaml-modules/lambdapi/default.nix        | 30 +++++--------------
 1 file changed, 7 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lambdapi/default.nix b/pkgs/development/ocaml-modules/lambdapi/default.nix
index 1929c71899e9..478786fc5038 100644
--- a/pkgs/development/ocaml-modules/lambdapi/default.nix
+++ b/pkgs/development/ocaml-modules/lambdapi/default.nix
@@ -4,15 +4,14 @@
   fetchpatch,
   buildDunePackage,
   alcotest,
-  dedukti,
   camlp-streams,
-  cmdliner,
   dream,
+  dune-site,
   lwt_ppx,
   menhir,
+  ppx_inline_test,
   pratter,
   sedlex,
-  stdlib-shims,
   timed,
   why3,
   yojson,
@@ -20,29 +19,15 @@
 
 buildDunePackage (finalAttrs: {
   pname = "lambdapi";
-  version = "3.0.0";
+  version = "4.0.0";
 
   minimalOCamlVersion = "4.14";
 
   src = fetchurl {
     url = "https://github.com/Deducteam/lambdapi/releases/download/${finalAttrs.version}/lambdapi-${finalAttrs.version}.tbz";
-    hash = "sha256-EGau0mGP2OakAMUUfb9V6pd86NP+LlGKxnhcZ3WhuL4=";
+    hash = "sha256-Di5z4OoMZ08SY7+F7TRT7T1ghNOO6imXSgO6njgtKdc=";
   };
 
-  patches = [
-    # Compatibility with cmdliner ≥ 2
-    (fetchpatch {
-      url = "https://github.com/Deducteam/lambdapi/commit/8e27c0f668915fbd49e32bdac246d6d515a64dd0.patch";
-      hash = "sha256-9CkvH1o81T9LP+IPogKGhoiIDP76/nRfq59ttU7r0fI=";
-    })
-    # Compatibility with dream ≥ 1.0.0
-    (fetchpatch {
-      url = "https://github.com/Deducteam/lambdapi/commit/72cc2f10d391932fe078ba5a401765e29a1d4cb7.patch";
-      includes = [ "*.ml" ];
-      hash = "sha256-XL4ECrkeuLtbXiZCUDmT5vruSy+JV8KZxlADLVEGQjA=";
-    })
-  ];
-
   nativeBuildInputs = [
     dream
     menhir
@@ -50,11 +35,11 @@ buildDunePackage (finalAttrs: {
   buildInputs = [ lwt_ppx ];
   propagatedBuildInputs = [
     camlp-streams
-    cmdliner
     dream
+    dune-site
+    ppx_inline_test
     pratter
     sedlex
-    stdlib-shims
     timed
     why3
     yojson
@@ -62,9 +47,8 @@ buildDunePackage (finalAttrs: {
 
   checkInputs = [
     alcotest
-    dedukti
   ];
-  doCheck = false; # anomaly: Sys_error("/homeless-shelter/.why3.conf: No such file or directory")
+  doCheck = true;
 
   meta = {
     homepage = "https://github.com/Deducteam/lambdapi";
