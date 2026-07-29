From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.crunch:_4.0.0_=E2=86=92_4.1.0?=
Date: Wed, 29 Jul 2026 14:30:01 +0000
Message-ID: <547106.patch.fe3d616b77f2@nixpkgs.nixlore.dev>
In-Reply-To: <547106@nixpkgs.nixlore.dev>
References: <547106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547106/commits/fe3d616b77f25956120da77fa3a51f4da5079884
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/crunch/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/ocaml/crunch/default.nix b/pkgs/development/tools/ocaml/crunch/default.nix
index 959a5c0b02f2..2a8edc672a6a 100644
--- a/pkgs/development/tools/ocaml/crunch/default.nix
+++ b/pkgs/development/tools/ocaml/crunch/default.nix
@@ -7,16 +7,13 @@
   ptime,
 }:
 
-buildDunePackage rec {
-
+buildDunePackage (finalAttrs: {
   pname = "crunch";
-  version = "4.0.0";
-
-  minimalOCamlVersion = "4.08";
+  version = "4.1.0";
 
   src = fetchurl {
-    url = "https://github.com/mirage/ocaml-crunch/releases/download/v${version}/crunch-${version}.tbz";
-    sha256 = "sha256-k5uNESntbGNMsPnMxvbUSqFwPNBc5gkfLuKgFilEuJs=";
+    url = "https://github.com/mirage/ocaml-crunch/releases/download/v${finalAttrs.version}/crunch-${finalAttrs.version}.tbz";
+    hash = "sha256-t3ddb7bmCUqMMf2/ISdQHZntjO6sQCcQVd1Sx5o+F+c=";
   };
 
   buildInputs = [ cmdliner ];
@@ -41,4 +38,4 @@ buildDunePackage rec {
     maintainers = [ lib.maintainers.vbgl ];
   };
 
-}
+})
