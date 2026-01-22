From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] ocamlPackages.odds: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:01 +0000
Message-ID: <482768.patch.a2842ed65264@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/a2842ed6526421784c459c0edb4eb5533f5a06e0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odds/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/odds/default.nix b/pkgs/development/ocaml-modules/odds/default.nix
index 058afef3d8aa..3db10abc9855 100644
--- a/pkgs/development/ocaml-modules/odds/default.nix
+++ b/pkgs/development/ocaml-modules/odds/default.nix
@@ -5,7 +5,7 @@
   menhir,
   cmdliner,
 }:
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "odds";
   version = "1.2";
 
@@ -13,8 +13,8 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "raphael-proust";
-    repo = pname;
-    tag = version;
+    repo = "odds";
+    tag = finalAttrs.version;
     hash = "sha256-tPDowkpsJQKCoeuXOb9zPORoudUvkRBZ3OzkH2QE2zg=";
   };
 
@@ -32,4 +32,4 @@ buildDunePackage rec {
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.Denommus ];
   };
-}
+})
