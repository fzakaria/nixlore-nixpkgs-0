From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml_lwt: remove
Date: Tue, 09 Dec 2025 15:52:16 +0000
Message-ID: <469317.patch.f3f01b9c03c9@nixpkgs.nixlore.dev>
In-Reply-To: <469317@nixpkgs.nixlore.dev>
References: <469317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469317/commits/f3f01b9c03c90d1e5fbebf2866b300ca370d90ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bdbad80498430804125f4989a10ddb7bb322db3f)
---
 pkgs/development/ocaml-modules/graphql/lwt.nix | 6 ++----
 pkgs/top-level/ocaml-packages.nix              | 3 +--
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/graphql/lwt.nix b/pkgs/development/ocaml-modules/graphql/lwt.nix
index 57df8a3f5232..cc458db986fa 100644
--- a/pkgs/development/ocaml-modules/graphql/lwt.nix
+++ b/pkgs/development/ocaml-modules/graphql/lwt.nix
@@ -2,7 +2,7 @@
   buildDunePackage,
   alcotest,
   graphql,
-  ocaml_lwt,
+  lwt,
 }:
 
 buildDunePackage {
@@ -10,11 +10,9 @@ buildDunePackage {
 
   inherit (graphql) version src;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [
     graphql
-    ocaml_lwt
+    lwt
   ];
 
   checkInputs = [ alcotest ];
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f109780364a2..93523d746c51 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1394,8 +1394,6 @@ let
 
         ocaml-lua = callPackage ../development/ocaml-modules/ocaml-lua { };
 
-        ocaml_lwt = lwt;
-
         ocaml-migrate-parsetree = ocaml-migrate-parsetree-1-8;
 
         ocaml-migrate-parsetree-1-8 =
@@ -2251,6 +2249,7 @@ let
         chacha = throw "chacha has been removed because it has been marked as broken since at least November 2024. It is now vendored inside mirage-crypto, consider using that instead."; # Added 2025-10-11
         gd4o = throw "ocamlPackages.gd4o is not maintained, use ocamlPackages.gd instead";
         ocaml-vdom = throw "2023-10-09: ocamlPackages.ocaml-vdom was renamed to ocamlPackages.vdom";
+        ocaml_lwt = throw "ocamlPackages.ocaml_lwt has been renamed to ocamlPackages.lwt"; # Added 2025-12-05
       }
     )).overrideScope
       liftJaneStreet;
