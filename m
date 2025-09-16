From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.lambdapi:_2.6.0_=E2=86=92_3.0.0?=
Date: Tue, 16 Sep 2025 04:19:31 +0000
Message-ID: <443331.patch.f7fa6b751beb@nixpkgs.nixlore.dev>
In-Reply-To: <443331@nixpkgs.nixlore.dev>
References: <443331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443331/commits/f7fa6b751beb1d306e74aaf83ff509c2b69879c6
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.pratter: 3.0.0 → 5.0.1
---
 pkgs/development/ocaml-modules/lambdapi/default.nix | 8 +++-----
 pkgs/development/ocaml-modules/pratter/default.nix  | 9 +++------
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lambdapi/default.nix b/pkgs/development/ocaml-modules/lambdapi/default.nix
index 9e6de8a37e8c..5dec72fd8101 100644
--- a/pkgs/development/ocaml-modules/lambdapi/default.nix
+++ b/pkgs/development/ocaml-modules/lambdapi/default.nix
@@ -4,7 +4,6 @@
   buildDunePackage,
   alcotest,
   dedukti,
-  bindlib,
   camlp-streams,
   cmdliner,
   dream,
@@ -20,13 +19,13 @@
 
 buildDunePackage rec {
   pname = "lambdapi";
-  version = "2.6.0";
+  version = "3.0.0";
 
-  minimalOCamlVersion = "4.12";
+  minimalOCamlVersion = "4.14";
 
   src = fetchurl {
     url = "https://github.com/Deducteam/lambdapi/releases/download/${version}/lambdapi-${version}.tbz";
-    hash = "sha256-0B5fE9suq6bk/jMGZxSeAFnUiGxlH/nWtnLbLfyXZe0=";
+    hash = "sha256-EGau0mGP2OakAMUUfb9V6pd86NP+LlGKxnhcZ3WhuL4=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +34,6 @@ buildDunePackage rec {
   ];
   buildInputs = [ lwt_ppx ];
   propagatedBuildInputs = [
-    bindlib
     camlp-streams
     cmdliner
     dream
diff --git a/pkgs/development/ocaml-modules/pratter/default.nix b/pkgs/development/ocaml-modules/pratter/default.nix
index 9c680b3ce742..375ab1d4ed31 100644
--- a/pkgs/development/ocaml-modules/pratter/default.nix
+++ b/pkgs/development/ocaml-modules/pratter/default.nix
@@ -2,28 +2,25 @@
   lib,
   fetchFromGitLab,
   buildDunePackage,
-  camlp-streams,
   alcotest,
   qcheck,
   qcheck-alcotest,
 }:
 
 buildDunePackage rec {
-  version = "3.0.0";
+  version = "5.0.1";
   pname = "pratter";
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.10";
 
   src = fetchFromGitLab {
     domain = "forge.tedomum.net";
     owner = "koizel";
     repo = "pratter";
     tag = version;
-    hash = "sha256-O9loVYPJ9xoYf221vBbclqNNq2AA3ImUFGHxtfK3Jwc=";
+    hash = "sha256-Ib7EplEvOuYcAS9cfzo5994SqCv2eiysLekYfH09IMw=";
   };
 
-  propagatedBuildInputs = [ camlp-streams ];
-
   checkInputs = [
     alcotest
     qcheck
