From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.prettym: 0.0.3 -> 0.0.5
Date: Thu, 05 Nov 2026 19:21:56 +0000
Message-ID: <583751.patch.1fe68bccfa24@nixpkgs.nixlore.dev>
In-Reply-To: <583751@nixpkgs.nixlore.dev>
References: <583751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583751/commits/1fe68bccfa24f001e8c5114d1442f9e91d3a5f10
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/prettym/default.nix          | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/prettym/default.nix b/pkgs/development/ocaml-modules/prettym/default.nix
index 00dd19e2c19e..49ffcd206358 100644
--- a/pkgs/development/ocaml-modules/prettym/default.nix
+++ b/pkgs/development/ocaml-modules/prettym/default.nix
@@ -1,33 +1,26 @@
 {
   alcotest,
   base64,
-  bigarray-overlap,
-  bigstringaf,
   buildDunePackage,
   fetchurl,
-  fmt,
   jsonm,
   ke,
+  bstr,
   lib,
   ptime,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "prettym";
-  version = "0.0.3";
+  version = "0.0.5";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/prettym/releases/download/${finalAttrs.version}/prettym-${finalAttrs.version}.tbz";
-    hash = "sha256-kXDxoRref02YpYSlvlK7a5FBX5ccbnWJQzG0axi5jwk=";
+    hash = "sha256-2sFZmW8HqSTF9UQZU6lcxipLX17txJwxZZIRr/CT1GI=";
   };
 
-  duneVersion = "3";
-  minimalOCamlVersion = "4.08";
-
   propagatedBuildInputs = [
-    bigarray-overlap
-    bigstringaf
-    fmt
+    bstr
     ke
   ];
 
@@ -43,6 +36,7 @@ buildDunePackage (finalAttrs: {
     description = "Simple bounded encoder to serialize human readable values and respect the 80-column constraint";
     license = lib.licenses.mit;
     homepage = "https://github.com/dinosaure/prettym";
-    maintainers = [ ];
+    changelog = "https://github.com/dinosaure/prettym/releases/tag/${finalAttrs.version}";
+    maintainers = [ lib.maintainers.skyesoss ];
   };
 })
