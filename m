From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.reason-react(-ppx): 0.15.0 -> 0.16.0
Date: Tue, 22 Jul 2025 16:38:25 +0000
Message-ID: <427502.patch.cd5235fb7c08@nixpkgs.nixlore.dev>
In-Reply-To: <427502@nixpkgs.nixlore.dev>
References: <427502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427502/commits/cd5235fb7c0839de47f8cb5bbafe8101a41dd65d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2fb4c9190e23e145c35455618fd3f5b733445ab1)
---
 pkgs/development/ocaml-modules/reason-react/default.nix | 9 ---------
 pkgs/development/ocaml-modules/reason-react/ppx.nix     | 4 ++--
 2 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/reason-react/default.nix b/pkgs/development/ocaml-modules/reason-react/default.nix
index d8defe1697bd..a447c3172d60 100644
--- a/pkgs/development/ocaml-modules/reason-react/default.nix
+++ b/pkgs/development/ocaml-modules/reason-react/default.nix
@@ -1,6 +1,5 @@
 {
   buildDunePackage,
-  fetchpatch,
   melange,
   reason,
   reason-react-ppx,
@@ -9,14 +8,6 @@
 buildDunePackage {
   pname = "reason-react";
   inherit (reason-react-ppx) version src;
-  patches = [
-    # Makes tests compatible with melange 5.0.0
-    (fetchpatch {
-      url = "https://github.com/reasonml/reason-react/commit/661e93553ae48af410895477c339be4f0a203437.patch";
-      includes = [ "test/*" ];
-      hash = "sha256-khxPxC/GpByjcEZDoQ1NdXoM/yQBAKmnUnt/d2k6WfQ=";
-    })
-  ];
   nativeBuildInputs = [
     reason
     melange
diff --git a/pkgs/development/ocaml-modules/reason-react/ppx.nix b/pkgs/development/ocaml-modules/reason-react/ppx.nix
index 16068a1e6358..5b41c7d95ed2 100644
--- a/pkgs/development/ocaml-modules/reason-react/ppx.nix
+++ b/pkgs/development/ocaml-modules/reason-react/ppx.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.15.0";
+  version = "0.16.0";
 in
 buildDunePackage {
   pname = "reason-react-ppx";
@@ -14,7 +14,7 @@ buildDunePackage {
   minimalOCamlVersion = "4.14";
   src = fetchurl {
     url = "https://github.com/reasonml/reason-react/releases/download/${version}/reason-react-${version}.tbz";
-    hash = "sha256-+pPJo/b50vp4pAC/ygI1LHB5O0pDJ1xpcQZOdFP8Q80=";
+    hash = "sha256-esPB+mvHHTQ3mUYILrkOjMELJxRDIsWleFcxIwOPQ1w=";
   };
   buildInputs = [
     ppxlib
