From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] ocamlPackages.prettym: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:48 +0000
Message-ID: <482768.patch.53fd02e0777f@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/53fd02e0777f2f62fa5b8346a1318ff7ccd2d2b6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/prettym/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/prettym/default.nix b/pkgs/development/ocaml-modules/prettym/default.nix
index a5e93870ff98..00dd19e2c19e 100644
--- a/pkgs/development/ocaml-modules/prettym/default.nix
+++ b/pkgs/development/ocaml-modules/prettym/default.nix
@@ -12,12 +12,12 @@
   ptime,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "prettym";
   version = "0.0.3";
 
   src = fetchurl {
-    url = "https://github.com/dinosaure/prettym/releases/download/${version}/prettym-${version}.tbz";
+    url = "https://github.com/dinosaure/prettym/releases/download/${finalAttrs.version}/prettym-${finalAttrs.version}.tbz";
     hash = "sha256-kXDxoRref02YpYSlvlK7a5FBX5ccbnWJQzG0axi5jwk=";
   };
 
@@ -45,4 +45,4 @@ buildDunePackage rec {
     homepage = "https://github.com/dinosaure/prettym";
     maintainers = [ ];
   };
-}
+})
