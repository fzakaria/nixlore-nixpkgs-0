From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] ocamlPackages.alcotest: small cleaning
Date: Mon, 24 Nov 2025 23:04:50 +0000
Message-ID: <464722.patch.6b5f649323e9@nixpkgs.nixlore.dev>
In-Reply-To: <464722@nixpkgs.nixlore.dev>
References: <464722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464722/commits/6b5f649323e9ebfb76d3faeb59bc5cf1fab804b3
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/alcotest/default.nix        | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/alcotest/default.nix b/pkgs/development/ocaml-modules/alcotest/default.nix
index f2cd3187e90f..38c29f03e47a 100644
--- a/pkgs/development/ocaml-modules/alcotest/default.nix
+++ b/pkgs/development/ocaml-modules/alcotest/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildDunePackage,
-  fetchurl,
+  fetchFromGitHub,
   astring,
   cmdliner,
   fmt,
@@ -11,13 +11,15 @@
   ocaml-syntax-shims,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "alcotest";
   version = "1.9.1";
 
-  src = fetchurl {
-    url = "https://github.com/mirage/alcotest/releases/download/${version}/alcotest-${version}.tbz";
-    hash = "sha256-HinDtB1DKQYhBbcj39o6/4a4zvXnx1ANDkkfxf145II=";
+  src = fetchFromGitHub {
+    owner = "mirage";
+    repo = "alcotest";
+    tag = finalAttrs.version;
+    hash = "sha256-c5GmcB+VzpRkJ6yN9/KjzR8SxNQcgruC+dZ3NmU5WxI=";
   };
 
   nativeBuildInputs = [ ocaml-syntax-shims ];
@@ -33,10 +35,10 @@ buildDunePackage rec {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/mirage/alcotest";
     description = "Lightweight and colourful test framework";
-    license = licenses.isc;
-    maintainers = [ maintainers.ericbmerritt ];
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ ericbmerritt ];
   };
-}
+})
