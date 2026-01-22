From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] ocamlPackages.pecu: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:21 +0000
Message-ID: <482768.patch.2936fde4b408@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/2936fde4b40867805e47ba935d2d17dab85e97b6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pecu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pecu/default.nix b/pkgs/development/ocaml-modules/pecu/default.nix
index a01ee07beca6..fdeff2e07cab 100644
--- a/pkgs/development/ocaml-modules/pecu/default.nix
+++ b/pkgs/development/ocaml-modules/pecu/default.nix
@@ -9,14 +9,14 @@
   astring,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "pecu";
   version = "0.7";
 
   minimalOCamlVersion = "4.03";
 
   src = fetchurl {
-    url = "https://github.com/mirage/pecu/releases/download/v${version}/pecu-${version}.tbz";
+    url = "https://github.com/mirage/pecu/releases/download/v${finalAttrs.version}/pecu-${finalAttrs.version}.tbz";
     hash = "sha256-rXR3tbFkKNM8MkQAZ2hJU9lO+qQ/qvYghXkYus6f13g=";
   };
 
@@ -35,4 +35,4 @@ buildDunePackage rec {
     homepage = "https://github.com/mirage/pecu";
     maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
