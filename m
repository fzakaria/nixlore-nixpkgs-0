From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchutils: enable structuredAttrs, use finalAttrs
Date: Fri, 14 Aug 2026 15:19:08 +0000
Message-ID: <552678.patch.8252bf7a3ebb@nixpkgs.nixlore.dev>
In-Reply-To: <552678@nixpkgs.nixlore.dev>
References: <552678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552678/commits/8252bf7a3ebb3da74fa7c3c4c91b89c6837d8b75
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/generic.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index 8d97eb12a7c2..73b13343a53a 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -10,12 +10,12 @@
   extraBuildInputs ? [ ],
   ...
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "patchutils";
   inherit version patches;
 
   src = fetchurl {
-    url = "https://cyberelk.net/tim/data/patchutils/stable/${pname}-${version}.tar.xz";
+    url = "https://cyberelk.net/tim/data/patchutils/stable/patchutils-${finalAttrs.version}.tar.xz";
     inherit sha256;
   };
 
@@ -37,19 +37,21 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  doCheck = lib.versionAtLeast version "0.3.4";
+  doCheck = lib.versionAtLeast finalAttrs.version "0.3.4";
 
   preCheck = ''
     patchShebangs tests
     chmod +x scripts/*
   ''
-  + lib.optionalString (lib.versionOlder version "0.4.2") ''
+  + lib.optionalString (lib.versionOlder finalAttrs.version "0.4.2") ''
     find tests -type f -name 'run-test' \
       -exec sed -i '{}' -e 's|/bin/echo|echo|g' \;
   '';
 
   strictDeps = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tools to manipulate patch files";
     homepage = "http://cyberelk.net/tim/software/patchutils";
@@ -57,4 +59,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ artturin ];
   };
-}
+})
