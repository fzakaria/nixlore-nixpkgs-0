From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.oxenstored: fix build with non-default versions of OCaml
Date: Wed, 09 Sep 2026 18:58:51 +0000
Message-ID: <561700.patch.4175cf5419ee@nixpkgs.nixlore.dev>
In-Reply-To: <561700@nixpkgs.nixlore.dev>
References: <561700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561700/commits/4175cf5419ee8b3d60606a8799214faea1a8e541
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/oxenstored/default.nix | 2 ++
 pkgs/top-level/ocaml-packages.nix                     | 6 +++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/oxenstored/default.nix b/pkgs/development/ocaml-modules/oxenstored/default.nix
index 883be23d57c9..3cfa749069c6 100644
--- a/pkgs/development/ocaml-modules/oxenstored/default.nix
+++ b/pkgs/development/ocaml-modules/oxenstored/default.nix
@@ -14,6 +14,8 @@ buildDunePackage (finalAttrs: {
   pname = "oxenstored";
   version = "25.3.0";
 
+  minimalOCamlVersion = "4.13";
+
   outputs = [
     "out"
     "doc"
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ee26c8e5b3f1..16f7425c1a4c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1700,7 +1700,11 @@ let
 
         owl-base = callPackage ../development/ocaml-modules/owl-base { };
 
-        oxenstored = callPackage ../development/ocaml-modules/oxenstored { };
+        oxenstored = callPackage ../development/ocaml-modules/oxenstored {
+          xen = pkgs.xen.override {
+            ocamlPackages = self;
+          };
+        };
 
         ### P ###
 
