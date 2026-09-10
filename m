From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freeipmi: fix clang build
Date: Thu, 10 Sep 2026 22:45:27 +0000
Message-ID: <562007.patch.79fc4672d510@nixpkgs.nixlore.dev>
In-Reply-To: <562007@nixpkgs.nixlore.dev>
References: <562007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562007/commits/79fc4672d510ccf86fd9169217b7529e8613d8d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fixed their makefile so this is no longer necessary.

(cherry picked from commit 3d1fb7c4d7d714d489f10077f1f54189458e2f3e)
---
 pkgs/by-name/fr/freeipmi/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/fr/freeipmi/package.nix b/pkgs/by-name/fr/freeipmi/package.nix
index 590fa84be642..917fbf6f51d1 100644
--- a/pkgs/by-name/fr/freeipmi/package.nix
+++ b/pkgs/by-name/fr/freeipmi/package.nix
@@ -18,13 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-+Vwrc3l8SgNBpCp7PEPvtglUxBMNCCrTSP1A2lVLToU=";
   };
 
-  postPatch = lib.optionalString stdenv.cc.isClang ''
-    substituteInPlace man/Makefile.in \
-      --replace-fail \
-        '$(CPP_FOR_BUILD) -nostdinc -w -C -P -I. -I$(top_srcdir)/man $@.pre $@' \
-        '$(CPP_FOR_BUILD) -nostdinc -w -C -P -I. -I$(top_srcdir)/man -o $@ $@.pre'
-  '';
-
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   buildInputs = [
