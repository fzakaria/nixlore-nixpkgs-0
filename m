From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/87] ocamlPackages.higlo: migrate to finalAttrs
Date: Thu, 22 Jan 2026 15:30:27 +0000
Message-ID: <482714.patch.5f33dfed0aa6@nixpkgs.nixlore.dev>
In-Reply-To: <482714@nixpkgs.nixlore.dev>
References: <482714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482714/commits/5f33dfed0aa6c3cdfb5ceb59e0abc559a4d29317
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/higlo/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/higlo/default.nix b/pkgs/development/ocaml-modules/higlo/default.nix
index f806dbb0be22..8fc3c25304bb 100644
--- a/pkgs/development/ocaml-modules/higlo/default.nix
+++ b/pkgs/development/ocaml-modules/higlo/default.nix
@@ -6,7 +6,7 @@
   xtmpl,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "higlo";
   version = "0.10.0";
 
@@ -14,7 +14,7 @@ buildDunePackage rec {
     domain = "framagit.org";
     owner = "zoggy";
     repo = "higlo";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-A5Su4+eBOq/WNdY/3EBQ3KqrRQuaCI1x25cEuoZp4Mo=";
   };
 
@@ -25,8 +25,8 @@ buildDunePackage rec {
 
   meta = {
     description = "OCaml library for syntax highlighting";
-    inherit (src.meta) homepage;
+    inherit ((finalAttrs.src.meta)) homepage;
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ regnat ];
   };
-}
+})
