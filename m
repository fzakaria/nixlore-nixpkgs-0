From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/87] ocamlPackages.middleware: migrate to finalAttrs
Date: Thu, 22 Jan 2026 15:31:31 +0000
Message-ID: <482714.patch.2da1f533e02d@nixpkgs.nixlore.dev>
In-Reply-To: <482714@nixpkgs.nixlore.dev>
References: <482714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482714/commits/2da1f533e02ddae972a9fc6e137924d5302d6b8e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/middleware/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/middleware/default.nix b/pkgs/development/ocaml-modules/middleware/default.nix
index 13371ab50e30..736b4a6ec0c1 100644
--- a/pkgs/development/ocaml-modules/middleware/default.nix
+++ b/pkgs/development/ocaml-modules/middleware/default.nix
@@ -5,14 +5,14 @@
   alcotest,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "middleware";
   version = "0.0.1";
 
   minimalOCamlVersion = "4.14.0";
 
   src = fetchurl {
-    url = "https://github.com/skolemlabs/middleware/releases/download/${version}/${pname}-${version}.tbz";
+    url = "https://github.com/skolemlabs/middleware/releases/download/${finalAttrs.version}/middleware-${finalAttrs.version}.tbz";
     hash = "sha256-zhLEGvyZiKrdBKWcEbB4PHvYzBlkrp1Ldnon0mP2Ypg=";
   };
 
@@ -25,8 +25,8 @@ buildDunePackage rec {
   meta = {
     description = "Composable stacked functions, which can respond to inner calls";
     homepage = "https://github.com/skolemlabs/middleware";
-    changelog = "https://github.com/skolemlabs/middleware/blob/${version}/CHANGES.md";
+    changelog = "https://github.com/skolemlabs/middleware/blob/${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sixstring982 ];
   };
-}
+})
