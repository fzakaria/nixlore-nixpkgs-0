From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] ocamlPackages.polynomial: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:25 +0000
Message-ID: <482768.patch.17a49a4f324a@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/17a49a4f324ae16a21957679570b4a92254fb23b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/polynomial/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/polynomial/default.nix b/pkgs/development/ocaml-modules/polynomial/default.nix
index e2f77205e70d..c4b44c2c57a7 100644
--- a/pkgs/development/ocaml-modules/polynomial/default.nix
+++ b/pkgs/development/ocaml-modules/polynomial/default.nix
@@ -6,7 +6,7 @@
   ff-sig,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "polynomial";
   version = "0.4.0";
   duneVersion = "3";
@@ -14,7 +14,7 @@ buildDunePackage rec {
   src = fetchFromGitLab {
     owner = "nomadic-labs";
     repo = "cryptography/ocaml-polynomial";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-is/PrYLCwStHiQsNq5OVRCwHdXjO2K2Z7FrXgytRfAU=";
   };
 
@@ -31,4 +31,4 @@ buildDunePackage rec {
     homepage = "https://gitlab.com/nomadic-labs/ocaml-polynomial";
     maintainers = [ lib.maintainers.ulrikstrid ];
   };
-}
+})
