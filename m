From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_ocamlPackages.alcotest:_1.9.1_=E2=86=92_1.10.0?=
Date: Mon, 09 Nov 2026 13:37:16 +0000
Message-ID: <585466.patch.3825a64c510f@nixpkgs.nixlore.dev>
In-Reply-To: <585466@nixpkgs.nixlore.dev>
References: <585466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585466/commits/3825a64c510fd39ea1533313584d34cccaa66472
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/alcotest/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/alcotest/default.nix b/pkgs/development/ocaml-modules/alcotest/default.nix
index 0a5cb3a78873..10fe5af37fb8 100644
--- a/pkgs/development/ocaml-modules/alcotest/default.nix
+++ b/pkgs/development/ocaml-modules/alcotest/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildDunePackage,
+  ocaml,
   fetchurl,
   astring,
   cmdliner,
@@ -13,11 +14,16 @@
 
 buildDunePackage (finalAttrs: {
   pname = "alcotest";
-  version = "1.9.1";
+  version = if lib.versionAtLeast ocaml.version "4.14" then "1.10.0" else "1.9.1";
 
   src = fetchurl {
     url = "https://github.com/mirage/alcotest/releases/download/${finalAttrs.version}/alcotest-${finalAttrs.version}.tbz";
-    hash = "sha256-HinDtB1DKQYhBbcj39o6/4a4zvXnx1ANDkkfxf145II=";
+    hash =
+      {
+        "1.10.0" = "sha256-5B9Zs9rquSfatrvstoXt9myHKYjzcmhWgHmpvfwxSXw=";
+        "1.9.1" = "sha256-HinDtB1DKQYhBbcj39o6/4a4zvXnx1ANDkkfxf145II=";
+      }
+      ."${finalAttrs.version}";
   };
 
   nativeBuildInputs = [ ocaml-syntax-shims ];
