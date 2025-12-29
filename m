From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.reason-react: 0.16.0 -> {0.16.0,0.17.0} depending on ppxlib version
Date: Mon, 29 Dec 2025 16:07:37 +0000
Message-ID: <475085.patch.ba7a21f3b46b@nixpkgs.nixlore.dev>
In-Reply-To: <475085@nixpkgs.nixlore.dev>
References: <475085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475085/commits/ba7a21f3b46bbf6e0d0aa0ed90b09958f9772baa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d73a7751495cb0c6769fa7ffcaa704ba068431cb)
---
 pkgs/development/ocaml-modules/reason-react/ppx.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/reason-react/ppx.nix b/pkgs/development/ocaml-modules/reason-react/ppx.nix
index 1df0a25207b4..578a35604678 100644
--- a/pkgs/development/ocaml-modules/reason-react/ppx.nix
+++ b/pkgs/development/ocaml-modules/reason-react/ppx.nix
@@ -3,15 +3,21 @@
   fetchurl,
   lib,
   ppxlib,
+  version ? if lib.versionAtLeast ppxlib.version "0.36" then "0.17.0" else "0.16.0",
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "reason-react-ppx";
-  version = "0.16.0";
+  inherit version;
   minimalOCamlVersion = "4.14";
   src = fetchurl {
     url = "https://github.com/reasonml/reason-react/releases/download/${finalAttrs.version}/reason-react-${finalAttrs.version}.tbz";
-    hash = "sha256-esPB+mvHHTQ3mUYILrkOjMELJxRDIsWleFcxIwOPQ1w=";
+    hash =
+      {
+        "0.16.0" = "sha256-esPB+mvHHTQ3mUYILrkOjMELJxRDIsWleFcxIwOPQ1w=";
+        "0.17.0" = "sha256-ArZ6CL1UjcGYPBvGnvQX7Qa16+mQT3T8mETHprT/MYw=";
+      }
+      ."${finalAttrs.version}";
   };
   buildInputs = [ ppxlib ];
   doCheck = false; # Needs to run in reason-react, see default.nix
@@ -20,6 +26,5 @@ buildDunePackage (finalAttrs: {
     homepage = "https://github.com/reasonml/reason-react";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vog ];
-    broken = lib.versionAtLeast ppxlib.version "0.36";
   };
 })
