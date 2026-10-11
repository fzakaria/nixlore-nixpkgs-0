From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphicsmagick: fix build by removing unecessary patch
Date: Sun, 11 Oct 2026 16:59:46 +0000
Message-ID: <572887.patch.f1479b84ea4d@nixpkgs.nixlore.dev>
In-Reply-To: <572887@nixpkgs.nixlore.dev>
References: <572887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572887/commits/f1479b84ea4d2c2e18b80193160398c835ea11f2
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphicsmagick/package.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
index 61cc3f12146a..c403b3f9b1e4 100644
--- a/pkgs/by-name/gr/graphicsmagick/package.nix
+++ b/pkgs/by-name/gr/graphicsmagick/package.nix
@@ -4,7 +4,6 @@
   callPackage,
   coreutils,
   fetchurl,
-  fetchpatch2,
   fixDarwinDylibNames,
   freetype,
   ghostscript,
@@ -36,21 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fvoHDcMRFrQxUGGzn4S8cYHosGC/YSFOya+FETGvnIE=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://foss.heptapod.net/graphicsmagick/graphicsmagick/-/commit/627b5b1b2fc2.patch";
-      hash = "sha256-J9T5+nxwzWp3DgaLeEXcu9XM1SwBUpIUqGPHpyfgcgE=";
-      name = "CVE-2026-103118.patch";
-      excludes = [
-        "magick/version.h"
-        "magick/gm_messages.mc"
-        "www/*"
-        "ChangeLog"
-        "VisualMagick/*"
-      ];
-    })
-  ];
-
   outputs = [
     "out"
     "man"
