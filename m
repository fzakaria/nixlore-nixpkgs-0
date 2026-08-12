From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coccinelle: modern derivation, move args out of top-level
Date: Wed, 12 Aug 2026 20:22:31 +0000
Message-ID: <552032.patch.aea3c5ec6989@nixpkgs.nixlore.dev>
In-Reply-To: <552032@nixpkgs.nixlore.dev>
References: <552032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552032/commits/aea3c5ec69899a17bc3cfc06713259424ab71fc4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/coccinelle/default.nix | 8 ++++++--
 pkgs/top-level/all-packages.nix                    | 4 +---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
index 74b046f75557..1b54815ef1a3 100644
--- a/pkgs/development/tools/misc/coccinelle/default.nix
+++ b/pkgs/development/tools/misc/coccinelle/default.nix
@@ -2,18 +2,21 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  ocamlPackages,
+  ocaml-ng,
   pkg-config,
   autoreconfHook,
 }:
 
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "coccinelle";
   version = "1.3.1";
 
   src = fetchFromGitHub {
     repo = "coccinelle";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     owner = "coccinelle";
     hash = "sha256-ZNWuloXhAXWNNoVWLOuDbC3e6KNL7nzM2346tB04qXA=";
   };
@@ -34,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   postPatch = ''
     # Ensure dependencies from Nixpkgs are picked up.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57f5bbbe422b..e078debe5565 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5016,9 +5016,7 @@ with pkgs;
     ];
   };
 
-  coccinelle = callPackage ../development/tools/misc/coccinelle {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
+  coccinelle = callPackage ../development/tools/misc/coccinelle { };
 
   credstash = with python3Packages; toPythonApplication credstash;
 
