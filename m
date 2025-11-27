From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocamlPackages.ptmap: small cleaning
Date: Thu, 27 Nov 2025 10:04:06 +0000
Message-ID: <465554.patch.c310e8aba710@nixpkgs.nixlore.dev>
In-Reply-To: <465554@nixpkgs.nixlore.dev>
References: <465554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465554/commits/c310e8aba710532ac8154f7299ff02be8e69f048
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed09646e90589d94c59a143fb028017864197638)
---
 pkgs/development/ocaml-modules/ptmap/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ptmap/default.nix b/pkgs/development/ocaml-modules/ptmap/default.nix
index da24c5757f36..1dd944ede8ac 100644
--- a/pkgs/development/ocaml-modules/ptmap/default.nix
+++ b/pkgs/development/ocaml-modules/ptmap/default.nix
@@ -6,15 +6,13 @@
   stdlib-shims,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ptmap";
   version = "2.0.5";
 
-  useDune2 = true;
-
   src = fetchurl {
-    url = "https://github.com/backtracking/ptmap/releases/download/${version}/ptmap-${version}.tbz";
-    sha256 = "1apk61fc1y1g7x3m3c91fnskvxp6i0vk5nxwvipj56k7x2pzilgb";
+    url = "https://github.com/backtracking/ptmap/releases/download/${finalAttrs.version}/ptmap-${finalAttrs.version}.tbz";
+    hash = "sha256-69H4r+hnmiJv3LzbMjeI5vY9tXUhsVFHPy/4wFww86o=";
   };
 
   buildInputs = [ stdlib-shims ];
@@ -28,4 +26,4 @@ buildDunePackage rec {
     license = lib.licenses.lgpl21;
     maintainers = [ ];
   };
-}
+})
