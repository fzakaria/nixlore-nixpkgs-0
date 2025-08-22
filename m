From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.multicore-magic:_2.3.0_=E2=86=92_2.3.?= =?utf-8?q?1?=
Date: Fri, 22 Aug 2025 11:52:29 +0000
Message-ID: <435862.patch.ada6b30d9969@nixpkgs.nixlore.dev>
In-Reply-To: <435862@nixpkgs.nixlore.dev>
References: <435862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435862/commits/ada6b30d9969e6ded72b2d651b86e9f5cf5f0a56
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/multicore-magic/default.nix          | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/multicore-magic/default.nix b/pkgs/development/ocaml-modules/multicore-magic/default.nix
index 534d47dfaa56..358e3aed57ea 100644
--- a/pkgs/development/ocaml-modules/multicore-magic/default.nix
+++ b/pkgs/development/ocaml-modules/multicore-magic/default.nix
@@ -2,17 +2,19 @@
   lib,
   buildDunePackage,
   fetchurl,
+  nodejs-slim,
   alcotest,
   domain_shims,
+  js_of_ocaml,
 }:
 
 buildDunePackage rec {
   pname = "multicore-magic";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/multicore-magic/releases/download/${version}/multicore-magic-${version}.tbz";
-    hash = "sha256-r50UqLOd2DoTz0CEXHpJMHX0fty+mGiAKTdtykgnzu4=";
+    hash = "sha256-Adcgi9yfEhhygbBK04H6N9ozg3O6JJWrXrD1MxUcGV8=";
   };
 
   doCheck = true;
@@ -21,6 +23,10 @@ buildDunePackage rec {
     alcotest
     domain_shims
   ];
+  nativeCheckInputs = [
+    nodejs-slim
+    js_of_ocaml
+  ];
 
   meta = {
     description = "Low-level multicore utilities for OCaml";
