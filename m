From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] ocamlPackages.mirage: use the default installPhase
Date: Sun, 27 Sep 2026 09:38:27 +0000
Message-ID: <567406.patch.b1ac091aa186@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/b1ac091aa186b5029b0b5c9de7b93fd3c6d6f223
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildDunePackage now installs the OCaml library into a separate dev
output, which is what the custom installPhase did. Man pages and
documentation now go into their own outputs.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/development/ocaml-modules/mirage/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage/default.nix b/pkgs/development/ocaml-modules/mirage/default.nix
index e0fb7af26d94..84032e92f687 100644
--- a/pkgs/development/ocaml-modules/mirage/default.nix
+++ b/pkgs/development/ocaml-modules/mirage/default.nix
@@ -1,6 +1,5 @@
 {
   buildDunePackage,
-  ocaml,
   mirage-runtime,
   astring,
   bos,
@@ -20,11 +19,6 @@ buildDunePackage (finalAttrs: {
 
   minimalOCamlVersion = "4.13";
 
-  outputs = [
-    "out"
-    "dev"
-  ];
-
   propagatedBuildInputs = [
     astring
     bos
@@ -41,12 +35,6 @@ buildDunePackage (finalAttrs: {
   # Tests need opam-monorepo
   doCheck = false;
 
-  installPhase = ''
-    runHook preInstall
-    dune install --prefix=$out --libdir=$dev/lib/ocaml/${ocaml.version}/site-lib/ mirage
-    runHook postInstall
-  '';
-
   meta = mirage-runtime.meta // {
     description = "MirageOS library operating system";
   };
