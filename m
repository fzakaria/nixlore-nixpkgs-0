From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/49] ocamlPackages.biotk: migrate to finalAttrs
Date: Wed, 21 Jan 2026 22:05:12 +0000
Message-ID: <482440.patch.7f0336621f59@nixpkgs.nixlore.dev>
In-Reply-To: <482440@nixpkgs.nixlore.dev>
References: <482440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482440/commits/7f0336621f5921d959b408af79c776003acd3f8e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/biotk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/biotk/default.nix b/pkgs/development/ocaml-modules/biotk/default.nix
index da97a0df3554..991cc0d35c5d 100644
--- a/pkgs/development/ocaml-modules/biotk/default.nix
+++ b/pkgs/development/ocaml-modules/biotk/default.nix
@@ -19,14 +19,14 @@
   vg,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "biotk";
   version = "0.3";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
-    url = "https://github.com/pveber/biotk/releases/download/v${version}/biotk-${version}.tbz";
+    url = "https://github.com/pveber/biotk/releases/download/v${finalAttrs.version}/biotk-${finalAttrs.version}.tbz";
     hash = "sha256-9eRd3qYteUxu/xNEUER/DHodr6cTCuPtSKr38x32gig=";
   };
 
@@ -54,4 +54,4 @@ buildDunePackage rec {
     description = "Toolkit for bioinformatics in OCaml";
     license = lib.licenses.cecill-c;
   };
-}
+})
