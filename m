From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ocamlPackages.either: small cleaning
Date: Thu, 27 Nov 2025 10:03:25 +0000
Message-ID: <465553.patch.17fd13a33141@nixpkgs.nixlore.dev>
In-Reply-To: <465553@nixpkgs.nixlore.dev>
References: <465553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465553/commits/17fd13a3314129a0188e1b1f64d9f128ba16b6f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a32e0d87efce09b1299b58720251ce1d20c0eb7)
---
 .../development/ocaml-modules/either/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/either/default.nix b/pkgs/development/ocaml-modules/either/default.nix
index 5967168061e8..5d69f1d37aa4 100644
--- a/pkgs/development/ocaml-modules/either/default.nix
+++ b/pkgs/development/ocaml-modules/either/default.nix
@@ -4,21 +4,19 @@
   fetchurl,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "either";
   version = "1.0.0";
 
   src = fetchurl {
-    url = "https://github.com/mirage/either/releases/download/${version}/either-${version}.tbz";
-    sha256 = "bf674de3312dee7b7215f07df1e8a96eb3d679164b8a918cdd95b8d97e505884";
+    url = "https://github.com/mirage/either/releases/download/${finalAttrs.version}/either-${finalAttrs.version}.tbz";
+    hash = "sha256-v2dN4zEt7ntyFfB98eipbrPWeRZLipGM3ZW42X5QWIQ=";
   };
 
-  useDune2 = true;
-
-  meta = with lib; {
+  meta = {
     description = "Compatibility Either module";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://github.com/mirage/either";
-    maintainers = [ maintainers.sternenseemann ];
+    maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
