From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] ocamlPackages.ppx_bap: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:31 +0000
Message-ID: <482768.patch.0ef77a609757@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/0ef77a609757f827a26bf5be20fc3574bf6afa2d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_bap/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_bap/default.nix b/pkgs/development/ocaml-modules/ppx_bap/default.nix
index 7d2b0af24d19..e8d4f8159e85 100644
--- a/pkgs/development/ocaml-modules/ppx_bap/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_bap/default.nix
@@ -16,7 +16,7 @@
   ppx_sexp_value ? null,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ppx_bap";
   version = "0.14";
 
@@ -24,8 +24,8 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "BinaryAnalysisPlatform";
-    repo = pname;
-    rev = "v${version}";
+    repo = "ppx_bap";
+    rev = "v${finalAttrs.version}";
     sha256 = "1c6rcdp8bicdiwqc2mb59cl9l2vxlp3y8hmnr9x924fq7acly248";
   };
 
@@ -54,9 +54,9 @@ buildDunePackage rec {
 
   meta = {
     description = "Set of ppx rewriters for BAP";
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
     mainProgram = "ppx-bap";
   };
-}
+})
