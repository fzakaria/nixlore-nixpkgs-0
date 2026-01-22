From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/81] ocamlPackages.fdkaac: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:48 +0000
Message-ID: <482503.patch.0bcb904ea174@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/0bcb904ea1748097d192a669b97a3461ef6269e3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/fdkaac/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fdkaac/default.nix b/pkgs/development/ocaml-modules/fdkaac/default.nix
index ccabbfcc2a5d..214d428e85ad 100644
--- a/pkgs/development/ocaml-modules/fdkaac/default.nix
+++ b/pkgs/development/ocaml-modules/fdkaac/default.nix
@@ -6,13 +6,13 @@
   fdk_aac,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "fdkaac";
   version = "0.3.3";
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-fdkaac";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-cTPPQKBq0EFo35eK7TXlszbodHYIg1g7v+yQ/rG7Y9I=";
   };
 
@@ -21,7 +21,7 @@ buildDunePackage rec {
 
   meta = {
     description = "OCaml binding for the fdk-aac library";
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     license = lib.licenses.gpl2Only;
     maintainers = [
       lib.maintainers.vbgl
@@ -29,4 +29,4 @@ buildDunePackage rec {
     ];
   };
 
-}
+})
