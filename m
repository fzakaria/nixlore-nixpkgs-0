From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] ocamlPackages.arp: small cleaning
Date: Mon, 24 Nov 2025 23:04:45 +0000
Message-ID: <464722.patch.9f67742a4ff7@nixpkgs.nixlore.dev>
In-Reply-To: <464722@nixpkgs.nixlore.dev>
References: <464722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464722/commits/9f67742a4ff78571f2046f4d0ca7c5ac4f74b6c2
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/arp/default.nix | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/arp/default.nix b/pkgs/development/ocaml-modules/arp/default.nix
index e1585623147e..8d79892caae5 100644
--- a/pkgs/development/ocaml-modules/arp/default.nix
+++ b/pkgs/development/ocaml-modules/arp/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildDunePackage,
-  fetchurl,
+  fetchFromGitHub,
   cstruct,
   duration,
   ethernet,
@@ -16,13 +16,15 @@
   mirage-vnetif,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "arp";
   version = "4.0.0";
 
-  src = fetchurl {
-    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    hash = "sha256-C2Bh/2NwZqCJEidCnkhwRMoW3AsbQtvwdFh9IiJkDaU=";
+  src = fetchFromGitHub {
+    owner = "mirage";
+    repo = "arp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B19xVWcN5q3/+JcitcW1kQp9X0HZOKH89eoJrdwaGdI=";
   };
 
   minimalOCamlVersion = "4.08";
@@ -46,10 +48,10 @@ buildDunePackage rec {
     mirage-vnetif
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Address Resolution Protocol purely in OCaml";
     homepage = "https://github.com/mirage/arp";
-    license = licenses.isc;
-    maintainers = with maintainers; [ sternenseemann ];
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ sternenseemann ];
   };
-}
+})
