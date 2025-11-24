From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_jasmin-compiler:_2025.06.1_=E2=86=92_2025.06.2?=
Date: Mon, 24 Nov 2025 04:14:51 +0000
Message-ID: <464459.patch.51e9fc92278f@nixpkgs.nixlore.dev>
In-Reply-To: <464459@nixpkgs.nixlore.dev>
References: <464459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464459/commits/51e9fc92278f58c9874191c45b99d3243887b32b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43bbac771a1c2b6cb12911304a37c1a70641c14d)
---
 pkgs/by-name/ja/jasmin-compiler/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ja/jasmin-compiler/package.nix b/pkgs/by-name/ja/jasmin-compiler/package.nix
index c2aae034b044..ea4c89f30ad7 100644
--- a/pkgs/by-name/ja/jasmin-compiler/package.nix
+++ b/pkgs/by-name/ja/jasmin-compiler/package.nix
@@ -2,18 +2,19 @@
   stdenv,
   lib,
   fetchurl,
+  dune_3,
   ocamlPackages,
   mpfr,
   ppl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jasmin-compiler";
-  version = "2025.06.1";
+  version = "2025.06.2";
 
   src = fetchurl {
-    url = "https://github.com/jasmin-lang/jasmin/releases/download/v${version}/jasmin-compiler-v${version}.tar.bz2";
-    hash = "sha256-6StC+mnafHMLDCbaz4QqcrT+vK9PIVeh3BizzOH4Wfo=";
+    url = "https://github.com/jasmin-lang/jasmin/releases/download/v${finalAttrs.version}/jasmin-compiler-v${finalAttrs.version}.tar.bz2";
+    hash = "sha256-qg0h9TLBVgoJOSRM/RyEFLorQsnRQDlg9FhQBEbLHrs=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
@@ -60,4 +61,4 @@ stdenv.mkDerivation rec {
     mainProgram = "jasminc";
     platforms = lib.platforms.all;
   };
-}
+})
