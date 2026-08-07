From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.wasm: clean-up
Date: Fri, 07 Aug 2026 09:52:30 +0000
Message-ID: <550135.patch.c0d425c553ca@nixpkgs.nixlore.dev>
In-Reply-To: <550135@nixpkgs.nixlore.dev>
References: <550135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550135/commits/c0d425c553cae6400beebd536ddadf9fe400805c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/wasm/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
index 24fe6fb00061..6f0974d6ea3c 100644
--- a/pkgs/development/ocaml-modules/wasm/default.nix
+++ b/pkgs/development/ocaml-modules/wasm/default.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   menhir,
-  odoc,
   buildDunePackage,
 }:
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "wasm";
   version = "2.0.2";
 
@@ -15,7 +13,7 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "WebAssembly";
     repo = "spec";
-    tag = "opam-${version}";
+    tag = "opam-${finalAttrs.version}";
     hash = "sha256-RbVGW6laC3trP6IhtA2tLrAYVbx0Oucox9FgoEvs6LQ=";
   };
 
@@ -26,7 +24,6 @@ buildDunePackage rec {
 
   nativeBuildInputs = [
     menhir
-    odoc
   ];
 
   meta = {
@@ -36,4 +33,4 @@ buildDunePackage rec {
     maintainers = [ lib.maintainers.vbgl ];
     homepage = "https://github.com/WebAssembly/spec/tree/main/interpreter";
   };
-}
+})
