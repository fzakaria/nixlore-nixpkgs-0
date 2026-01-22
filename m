From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/81] ocamlPackages.fiber: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:50 +0000
Message-ID: <482503.patch.18ba535a61e8@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/18ba535a61e8c2cbb1fe4c592bd6448cc2f26aca
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/fiber/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fiber/default.nix b/pkgs/development/ocaml-modules/fiber/default.nix
index 37e008884d1d..fc9eafe6d088 100644
--- a/pkgs/development/ocaml-modules/fiber/default.nix
+++ b/pkgs/development/ocaml-modules/fiber/default.nix
@@ -7,12 +7,12 @@
   stdune,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "fiber";
   version = "3.7.0";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-dune/fiber/releases/download/${version}/fiber-lwt-${version}.tbz";
+    url = "https://github.com/ocaml-dune/fiber/releases/download/${finalAttrs.version}/fiber-lwt-${finalAttrs.version}.tbz";
     hash = "sha256-hkihWuk/5pQpmc42iHQpo5E7YoKcRxTlIMwOehw7loI=";
   };
 
@@ -33,4 +33,4 @@ buildDunePackage rec {
     maintainers = [ ];
     license = lib.licenses.mit;
   };
-}
+})
