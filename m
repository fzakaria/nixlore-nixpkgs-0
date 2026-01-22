From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/81] ocamlPackages.diet: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:15 +0000
Message-ID: <482503.patch.50bf7110630d@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/50bf7110630dd3ea39cf84f1f00a84c3ecdffd6a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/diet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/diet/default.nix b/pkgs/development/ocaml-modules/diet/default.nix
index 0547bd8f6568..f064a83cb471 100644
--- a/pkgs/development/ocaml-modules/diet/default.nix
+++ b/pkgs/development/ocaml-modules/diet/default.nix
@@ -7,12 +7,12 @@
   ounit,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "diet";
   version = "0.4";
 
   src = fetchurl {
-    url = "https://github.com/mirage/ocaml-diet/releases/download/v${version}/diet-v${version}.tbz";
+    url = "https://github.com/mirage/ocaml-diet/releases/download/v${finalAttrs.version}/diet-v${finalAttrs.version}.tbz";
     sha256 = "96acac2e4fdedb5f47dd8ad2562e723d85ab59cd1bd85554df21ec907b071741";
   };
 
@@ -28,4 +28,4 @@ buildDunePackage rec {
     description = "Simple implementation of Discrete Interval Encoding Trees";
     license = lib.licenses.isc;
   };
-}
+})
