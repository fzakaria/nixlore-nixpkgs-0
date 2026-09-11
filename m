From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_ocamlPackages.httpcats:_0.2.1_=E2=86=92_0.3.1?=
Date: Fri, 11 Sep 2026 10:02:45 +0000
Message-ID: <562227.patch.28577ecb66d7@nixpkgs.nixlore.dev>
In-Reply-To: <562227@nixpkgs.nixlore.dev>
References: <562227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562227/commits/28577ecb66d755d294e73133296a6b3edd9af848
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cded4f5cd4bcf57c7dfcae3b91e349273dcfad90)
---
 .../ocaml-modules/httpcats/default.nix        | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/ocaml-modules/httpcats/default.nix b/pkgs/development/ocaml-modules/httpcats/default.nix
index a77e462c19d2..c25d75a3e446 100644
--- a/pkgs/development/ocaml-modules/httpcats/default.nix
+++ b/pkgs/development/ocaml-modules/httpcats/default.nix
@@ -1,6 +1,5 @@
 {
-  fetchpatch2,
-  fetchzip,
+  fetchurl,
   buildDunePackage,
   lib,
   logs,
@@ -12,27 +11,20 @@
   tls-miou-unix,
   dns-client-miou-unix,
   happy-eyeballs-miou-unix,
-  mirage-crypto-rng-miou-unix,
+  mirage-crypto-rng,
   alcotest,
   digestif,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "httpcats";
-  version = "0.2.1";
+  version = "0.3.1";
 
-  src = fetchzip {
+  src = fetchurl {
     url = "https://github.com/robur-coop/httpcats/releases/download/v${finalAttrs.version}/httpcats-${finalAttrs.version}.tbz";
-    hash = "sha256-ehtwxQGHw8igzI0dy2Zzs+VOqvck/tAUuuJl+jSpVU8=";
+    hash = "sha256-5BymoyJS5JykTnSee0HhSKzbHkb8j6COuY7tZtGDGh0=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/robur-coop/httpcats/commit/d8787555d4831e0488780d42bd2c65de662d1d38.patch";
-      hash = "sha256-6zXPb+mvw2rcEMv28b0npcL8cKl3CASxDbl7FOAGsXs=";
-    })
-  ];
-
   propagatedBuildInputs = [
     h2
     h1
@@ -49,7 +41,7 @@ buildDunePackage (finalAttrs: {
   checkInputs = [
     logs
     fmt
-    mirage-crypto-rng-miou-unix
+    mirage-crypto-rng
     alcotest
     digestif
   ];
