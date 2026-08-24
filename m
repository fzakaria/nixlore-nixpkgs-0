From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] patchutils: enable structuredAttrs, use finalAttrs
Date: Mon, 24 Aug 2026 09:35:32 +0000
Message-ID: <556004.patch.2c44f4182629@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/2c44f4182629e3e70feb3cc63250953c273a42c6
X-GitHub-Login: aaronjheng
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
