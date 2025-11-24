From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] ocamlPackages.ansiterminal: small cleaning
Date: Mon, 24 Nov 2025 23:04:41 +0000
Message-ID: <464722.patch.d1fd763e6b0b@nixpkgs.nixlore.dev>
In-Reply-To: <464722@nixpkgs.nixlore.dev>
References: <464722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464722/commits/d1fd763e6b0b76076e1cc68aa160960b026c8a41
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ansiterminal/default.nix    | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ansiterminal/default.nix b/pkgs/development/ocaml-modules/ansiterminal/default.nix
index d8ad58b6c45d..9690b0087f9d 100644
--- a/pkgs/development/ocaml-modules/ansiterminal/default.nix
+++ b/pkgs/development/ocaml-modules/ansiterminal/default.nix
@@ -1,16 +1,18 @@
 {
   lib,
   buildDunePackage,
-  fetchurl,
+  fetchFromGitHub,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ANSITerminal";
   version = "0.8.5";
 
-  src = fetchurl {
-    url = "https://github.com/Chris00/ANSITerminal/releases/download/${version}/ANSITerminal-${version}.tbz";
-    hash = "sha256-q3OyGLajAmfSu8QzEtzzE5gbiwvsVV2SsGuHZkst0w4=";
+  src = fetchFromGitHub {
+    owner = "Chris00";
+    repo = "ANSITerminal";
+    tag = finalAttrs.version;
+    hash = "sha256-MBSKjpEhLjZLyGNtH/RDiWNIDU5f3uo9SLfXPQSzWBQ=";
   };
 
   postPatch = ''
@@ -19,7 +21,7 @@ buildDunePackage rec {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Module allowing to use the colors and cursor movements on ANSI terminals";
     longDescription = ''
       ANSITerminal is a module allowing to use the colors and cursor
@@ -27,7 +29,7 @@ buildDunePackage rec {
       this part is currently work in progress).
     '';
     homepage = "https://github.com/Chris00/ANSITerminal";
-    license = licenses.lgpl3;
-    maintainers = [ maintainers.jirkamarsik ];
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ jirkamarsik ];
   };
-}
+})
