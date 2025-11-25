From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.ezxmlm: small cleaning
Date: Tue, 25 Nov 2025 15:03:00 +0000
Message-ID: <464953.patch.403f5d1a81a1@nixpkgs.nixlore.dev>
In-Reply-To: <464953@nixpkgs.nixlore.dev>
References: <464953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464953/commits/403f5d1a81a16b74004b9dfd77e64c477bb2528c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b17601302456bcd9de387cb6872de5b3829c55e7)
---
 .../development/ocaml-modules/ezxmlm/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ezxmlm/default.nix b/pkgs/development/ocaml-modules/ezxmlm/default.nix
index d0ac55f6787e..7e38b9b14c2d 100644
--- a/pkgs/development/ocaml-modules/ezxmlm/default.nix
+++ b/pkgs/development/ocaml-modules/ezxmlm/default.nix
@@ -5,20 +5,18 @@
   xmlm,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ezxmlm";
   version = "1.1.0";
 
-  useDune2 = true;
-
   src = fetchurl {
-    url = "https://github.com/mirage/ezxmlm/releases/download/v${version}/ezxmlm-v${version}.tbz";
-    sha256 = "123dn4h993mlng9gzf4nc6mw75ja7ndcxkbkwfs48j5jk1z05j6d";
+    url = "https://github.com/mirage/ezxmlm/releases/download/v${finalAttrs.version}/ezxmlm-v${finalAttrs.version}.tbz";
+    hash = "sha256-zcgCfpiySES043PNzpo9SpbDq2GWuP/Ss7SOlCCxbYg=";
   };
 
   propagatedBuildInputs = [ xmlm ];
 
-  meta = with lib; {
+  meta = {
     description = "Combinators to use with xmlm for parsing and selection";
     longDescription = ''
       An "easy" interface on top of the xmlm library. This version provides
@@ -31,8 +29,8 @@ buildDunePackage rec {
       types in this library are more specific than Xmlm, it should interoperate
       just fine with it if you decide to switch over.
     '';
-    maintainers = [ maintainers.carlosdagos ];
+    maintainers = [ lib.maintainers.carlosdagos ];
     homepage = "https://github.com/mirage/ezxmlm/";
-    license = licenses.isc;
+    license = lib.licenses.isc;
   };
-}
+})
