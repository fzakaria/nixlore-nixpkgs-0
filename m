From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] ocamlPackages.nice_parser: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:29:42 +0000
Message-ID: <482768.patch.e959d709794f@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/e959d709794f8b9d0a8340c40659c3bd6eb9760c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/nice_parser/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/nice_parser/default.nix b/pkgs/development/ocaml-modules/nice_parser/default.nix
index bb47fe25eb31..9a144efe2638 100644
--- a/pkgs/development/ocaml-modules/nice_parser/default.nix
+++ b/pkgs/development/ocaml-modules/nice_parser/default.nix
@@ -5,7 +5,7 @@
   stdio,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "nice_parser";
   version = "1.0.0";
   minimalOCamlVersion = "4.07";
@@ -13,7 +13,7 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "smolkaj";
     repo = "nice-parser";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-h1rqdv19tUH3CsL3OLsTmKir7YCYt4PaW19ymotEvIY=";
   };
 
@@ -22,9 +22,9 @@ buildDunePackage rec {
   ];
 
   meta = {
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     description = "Nice parsers without the boilerplate";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.tiferrei ];
   };
-}
+})
