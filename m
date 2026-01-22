From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] ocamlPackages.npy: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:29:44 +0000
Message-ID: <482768.patch.06e78b9b16ea@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/06e78b9b16ea939237b2f317ac04a38cb06cc0d7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/npy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/npy/default.nix b/pkgs/development/ocaml-modules/npy/default.nix
index 763f159a20c3..b70b44363989 100644
--- a/pkgs/development/ocaml-modules/npy/default.nix
+++ b/pkgs/development/ocaml-modules/npy/default.nix
@@ -6,7 +6,7 @@
   camlzip,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "npy";
   version = "0.0.9";
 
@@ -16,8 +16,8 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "LaurentMazare";
-    repo = "${pname}-ocaml";
-    rev = version;
+    repo = "npy-ocaml";
+    rev = finalAttrs.version;
     hash = "sha256:1fryglkm20h6kdqjl55b7065b34bdg3g3p6j0jv33zvd1m5888m1";
   };
 
@@ -27,9 +27,9 @@ buildDunePackage rec {
   doCheck = true;
 
   meta = {
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     description = "OCaml implementation of the Npy format spec";
     maintainers = [ lib.maintainers.bcdarwin ];
     license = lib.licenses.asl20;
   };
-}
+})
