From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.x509: 1.1.0 -> 1.1.1
Date: Fri, 03 Jul 2026 14:40:51 +0000
Message-ID: <538135.patch.a4a2a9aa8ccc@nixpkgs.nixlore.dev>
In-Reply-To: <538135@nixpkgs.nixlore.dev>
References: <538135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538135/commits/a4a2a9aa8ccc7ca9cd1fb5fdc338e2b66fc17dab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/x509/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
index a9eb4388442b..420fd91d628f 100644
--- a/pkgs/development/ocaml-modules/x509/default.nix
+++ b/pkgs/development/ocaml-modules/x509/default.nix
@@ -17,15 +17,13 @@
   ohex,
 }:
 
-buildDunePackage rec {
-  minimalOCamlVersion = "4.08";
-
+buildDunePackage (finalAttrs: {
   pname = "x509";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
-    url = "https://github.com/mirleft/ocaml-x509/releases/download/v${version}/x509-${version}.tbz";
-    hash = "sha256-BYQ74iwQ9MoOzyStOasALolWD1PMIhKKw9FHReFr+n0=";
+    url = "https://github.com/mirleft/ocaml-x509/releases/download/v${finalAttrs.version}/x509-${finalAttrs.version}.tbz";
+    hash = "sha256-trFZ3Fa6RcNzAn8g5gd5te+Nb7eFTotCio3Zr+FAylU=";
   };
 
   checkInputs = [ alcotest ];
@@ -50,6 +48,6 @@ buildDunePackage rec {
     homepage = "https://github.com/mirleft/ocaml-x509";
     description = "X509 (RFC5280) handling in OCaml";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ vbgl ];
+    maintainers = [ ];
   };
-}
+})
