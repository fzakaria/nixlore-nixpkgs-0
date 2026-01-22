From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/87] ocamlPackages.miou: migrate to finalAttrs
Date: Thu, 22 Jan 2026 15:31:34 +0000
Message-ID: <482714.patch.67758788bacc@nixpkgs.nixlore.dev>
In-Reply-To: <482714@nixpkgs.nixlore.dev>
References: <482714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482714/commits/67758788bacca170bc092fc7dd31ad6818eb7c64
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/miou/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/miou/default.nix b/pkgs/development/ocaml-modules/miou/default.nix
index d02f4fd795c4..cf69559578ac 100644
--- a/pkgs/development/ocaml-modules/miou/default.nix
+++ b/pkgs/development/ocaml-modules/miou/default.nix
@@ -4,22 +4,22 @@
   fetchurl,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "miou";
   version = "0.4.0";
 
   minimalOCamlVersion = "5.0.0";
 
   src = fetchurl {
-    url = "https://github.com/robur-coop/miou/releases/download/v${version}/miou-${version}.tbz";
+    url = "https://github.com/robur-coop/miou/releases/download/v${finalAttrs.version}/miou-${finalAttrs.version}.tbz";
     hash = "sha256-2a5SET2SPyQloTdcWU9KzPYRcXgK8e8hHbu6OP9R2s8=";
   };
 
   meta = {
     description = "Composable concurrency primitives for OCaml";
     homepage = "https://git.robur.coop/robur/miou";
-    changelog = "https://git.robur.coop/robur/miou/src/tag/v${version}/CHANGES.md";
+    changelog = "https://git.robur.coop/robur/miou/src/tag/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
