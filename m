From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/81] ocamlPackages.eliom: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:37 +0000
Message-ID: <482503.patch.5e27a68f00e3@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/5e27a68f00e305d911d64f2d828dd50f6b04623e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eliom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
index dd058c0eecc4..582a4644d695 100644
--- a/pkgs/development/ocaml-modules/eliom/default.nix
+++ b/pkgs/development/ocaml-modules/eliom/default.nix
@@ -17,14 +17,14 @@
   ocsipersist,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "eliom";
   version = "11.1.1";
 
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "eliom";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-ALuoyO6axNQEeBteBVIFwdoSrbLxxcaSTObAcLPGIvo=";
   };
 
@@ -72,4 +72,4 @@ buildDunePackage rec {
     broken = true;
     maintainers = [ lib.maintainers.gal_bolle ];
   };
-}
+})
