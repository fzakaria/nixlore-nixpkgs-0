From: =?utf-8?q?Johannes_R=C3=B6hl?= <joroehl@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ut1999: provide ISO file sources as passthru
Date: Fri, 29 May 2026 08:49:39 +0000
Message-ID: <525481.patch.e3e2d9323a23@nixpkgs.nixlore.dev>
In-Reply-To: <525481@nixpkgs.nixlore.dev>
References: <525481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525481/commits/e3e2d9323a235b50fcd7b5f445923c00568f2144
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It itches me that the Unreal Tournament 99 ISOs are redownloaded for
many system updates and disscussed the issue on
[discourse](https://discourse.nixos.org/t/preventing-ut1999-iso-redownloads/77870).
The solution is to add the ISOs as dependencies to prevent them from
getting garbage collected. However one has to repeat the `fetchurl` from
the `package.nix`. In order to avoid this repetition, this commit
provides them as `passthru`.

Note this commit does not change the hash of the `ut1999` derivation and
therefore does not trigger a rebuilt of the package.
---
 pkgs/by-name/ut/ut1999/package.nix | 32 ++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
index 299cb39c263e..b70cbb0c3689 100644
--- a/pkgs/by-name/ut/ut1999/package.nix
+++ b/pkgs/by-name/ut/ut1999/package.nix
@@ -43,15 +43,21 @@ let
     # fat binary
     aarch64-darwin = x86_64-darwin;
   };
+  # This upload of the game is officially sanctioned by OldUnreal (who has received permission from Epic Games to link to archive.org) and the UT99.org community
+  # This is a copy of the original Unreal Tournament: Game of the Year Edition (also known as UT or UT99). The first ISO contains the base game.
+  iso1 = fetchurl {
+    url = "https://archive.org/download/ut-goty/UT_GOTY_CD1.iso";
+    hash = "sha256-4YSYTKiPABxd3VIDXXbNZOJm4mx0l1Fhte1yNmx0cE8=";
+  };
+  # The second ISO contains bonus maps and game modes
+  iso2 = fetchurl {
+    url = "https://archive.org/download/ut-goty/UT_GOTY_CD2.iso";
+    hash = "sha256-2V2O4c+VVi7gI/1UA17IgT1CdfY9GEdCMiCYbtyNANg=";
+  };
   baseGame =
     runCommand "ut1999-iso1"
       {
-        # This upload of the game is officially sanctioned by OldUnreal (who has received permission from Epic Games to link to archive.org) and the UT99.org community
-        # This is a copy of the original Unreal Tournament: Game of the Year Edition (also known as UT or UT99). The first ISO contains the base game.
-        src = fetchurl {
-          url = "https://archive.org/download/ut-goty/UT_GOTY_CD1.iso";
-          hash = "sha256-4YSYTKiPABxd3VIDXXbNZOJm4mx0l1Fhte1yNmx0cE8=";
-        };
+        src = iso1;
         nativeBuildInputs = [ libarchive ];
       }
       ''
@@ -62,11 +68,7 @@ let
   bonusPacks =
     runCommand "ut1999-iso2"
       {
-        # The second ISO contains bonus maps and game modes
-        src = fetchurl {
-          url = "https://archive.org/download/ut-goty/UT_GOTY_CD2.iso";
-          hash = "sha256-2V2O4c+VVi7gI/1UA17IgT1CdfY9GEdCMiCYbtyNANg=";
-        };
+        src = iso2;
         nativeBuildInputs = [ libarchive ];
       }
       ''
@@ -219,6 +221,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru = {
+    # The ISOs can be appended to `system.extraDependencies` in order to prevent them from getting garbage collected and redownloaded during rebuilds.
+    isos = [
+      iso1
+      iso2
+    ];
+  };
+
   meta = {
     description = "Unreal Tournament GOTY (1999) with the OldUnreal patch";
     license = lib.licenses.unfree;
