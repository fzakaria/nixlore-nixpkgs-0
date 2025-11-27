From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.opti: small cleaning
Date: Thu, 27 Nov 2025 10:04:05 +0000
Message-ID: <465554.patch.1e8a7dbd83c2@nixpkgs.nixlore.dev>
In-Reply-To: <465554@nixpkgs.nixlore.dev>
References: <465554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465554/commits/1e8a7dbd83c2c9353297cc69d687670c25406f7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e38f06740a231e28b08f3fd04d7fd3e87288b666)
---
 .../development/ocaml-modules/opti/default.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/opti/default.nix b/pkgs/development/ocaml-modules/opti/default.nix
index c0eec8aa06c7..31f2f91c26e5 100644
--- a/pkgs/development/ocaml-modules/opti/default.nix
+++ b/pkgs/development/ocaml-modules/opti/default.nix
@@ -4,23 +4,19 @@
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "opti";
   version = "1.0.3";
 
-  useDune2 = true;
-
-  minimalOCamlVersion = "4.02";
-
   src = fetchurl {
-    url = "https://github.com/magnusjonsson/opti/releases/download/${version}/opti-${version}.tbz";
-    sha256 = "ed9ba56dc06e9d2b1bf097964cc65ea37db787d4f239c13d0dd74693f5b50a1e";
+    url = "https://github.com/magnusjonsson/opti/releases/download/${finalAttrs.version}/opti-${finalAttrs.version}.tbz";
+    hash = "sha256-7ZulbcBunSsb8JeWTMZeo323h9TyOcE9DddGk/W1Ch4=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "DSL to generate fast incremental C code from declarative specifications";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.jmagnusj ];
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.jmagnusj ];
     homepage = "https://github.com/magnusjonsson/opti";
   };
-}
+})
