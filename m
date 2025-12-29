From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.reason-react: use finalAttrs pattern
Date: Mon, 29 Dec 2025 16:07:36 +0000
Message-ID: <475085.patch.0014ede7fbc1@nixpkgs.nixlore.dev>
In-Reply-To: <475085@nixpkgs.nixlore.dev>
References: <475085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475085/commits/0014ede7fbc1b591cfb1f064b121d51005ad56ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a282c99f4ff2613552dbc306cc1fee9ad06a674e)
---
 .../ocaml-modules/reason-react/default.nix            |  4 ++--
 pkgs/development/ocaml-modules/reason-react/ppx.nix   | 11 ++++-------
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/reason-react/default.nix b/pkgs/development/ocaml-modules/reason-react/default.nix
index a447c3172d60..148a79fe5cee 100644
--- a/pkgs/development/ocaml-modules/reason-react/default.nix
+++ b/pkgs/development/ocaml-modules/reason-react/default.nix
@@ -5,7 +5,7 @@
   reason-react-ppx,
 }:
 
-buildDunePackage {
+buildDunePackage (finalAttrs: {
   pname = "reason-react";
   inherit (reason-react-ppx) version src;
   nativeBuildInputs = [
@@ -25,4 +25,4 @@ buildDunePackage {
   meta = reason-react-ppx.meta // {
     description = "Reason bindings for React.js";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-react/ppx.nix b/pkgs/development/ocaml-modules/reason-react/ppx.nix
index d81cbf021849..1df0a25207b4 100644
--- a/pkgs/development/ocaml-modules/reason-react/ppx.nix
+++ b/pkgs/development/ocaml-modules/reason-react/ppx.nix
@@ -5,15 +5,12 @@
   ppxlib,
 }:
 
-let
-  version = "0.16.0";
-in
-buildDunePackage {
+buildDunePackage (finalAttrs: {
   pname = "reason-react-ppx";
-  inherit version;
+  version = "0.16.0";
   minimalOCamlVersion = "4.14";
   src = fetchurl {
-    url = "https://github.com/reasonml/reason-react/releases/download/${version}/reason-react-${version}.tbz";
+    url = "https://github.com/reasonml/reason-react/releases/download/${finalAttrs.version}/reason-react-${finalAttrs.version}.tbz";
     hash = "sha256-esPB+mvHHTQ3mUYILrkOjMELJxRDIsWleFcxIwOPQ1w=";
   };
   buildInputs = [ ppxlib ];
@@ -25,4 +22,4 @@ buildDunePackage {
     maintainers = [ lib.maintainers.vog ];
     broken = lib.versionAtLeast ppxlib.version "0.36";
   };
-}
+})
