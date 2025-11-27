From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocamlPackages.lacaml: small cleaning
Date: Thu, 27 Nov 2025 10:03:28 +0000
Message-ID: <465553.patch.5d8dda5c68dd@nixpkgs.nixlore.dev>
In-Reply-To: <465553@nixpkgs.nixlore.dev>
References: <465553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465553/commits/5d8dda5c68ddc50a296ce4dfa49343505176644c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd704b8b204d0d4849cdea101acfd90e77010193)
---
 .../ocaml-modules/lacaml/default.nix           | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lacaml/default.nix b/pkgs/development/ocaml-modules/lacaml/default.nix
index d82525956943..ed777f9df77e 100644
--- a/pkgs/development/ocaml-modules/lacaml/default.nix
+++ b/pkgs/development/ocaml-modules/lacaml/default.nix
@@ -9,17 +9,13 @@
 
 assert (!blas.isILP64) && (!lapack.isILP64);
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "lacaml";
   version = "11.1.1";
 
-  useDune2 = true;
-
-  minimalOCamlVersion = "4.08";
-
   src = fetchurl {
-    url = "https://github.com/mmottl/lacaml/releases/download/${version}/lacaml-${version}.tbz";
-    sha256 = "sha256-NEs7A/lfA+8AE6k19EPW02e1pseDE7HobGSB/ZwLcoc=";
+    url = "https://github.com/mmottl/lacaml/releases/download/${finalAttrs.version}/lacaml-${finalAttrs.version}.tbz";
+    hash = "sha256-NEs7A/lfA+8AE6k19EPW02e1pseDE7HobGSB/ZwLcoc=";
   };
 
   buildInputs = [ dune-configurator ];
@@ -28,10 +24,10 @@ buildDunePackage rec {
     blas
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://mmottl.github.io/lacaml";
     description = "OCaml bindings for BLAS and LAPACK";
-    license = licenses.lgpl21Plus;
-    maintainers = [ maintainers.vbgl ];
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
