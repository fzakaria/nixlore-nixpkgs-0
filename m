From: "Fritz Stracke" <fritz.stracke@rwth-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hamlib_4: 4.6.2 -> 4.7.1
Date: Fri, 05 Jun 2026 16:40:53 +0000
Message-ID: <528494.patch.07feee855f1d@nixpkgs.nixlore.dev>
In-Reply-To: <528494@nixpkgs.nixlore.dev>
References: <528494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528494/commits/07feee855f1d8b87aa29796cf62b7be27b9269d0
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update hamlib_4 to latest version for additional rig support.
This automatically propagates to packages using the hamlib library as a
dependency, allowing the usage of new hardware in said programs.

Additionally update repo source to github as org switched there as main
repository.

Release notes of v4.1.7: https://github.com/Hamlib/Hamlib/releases/tag/4.7.1
Full commit-log since v4.6.2: https://github.com/Hamlib/Hamlib/compare/4.6.2...4.7.1

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ha/hamlib_4/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ha/hamlib_4/package.nix b/pkgs/by-name/ha/hamlib_4/package.nix
index 1eade7399d8e..002afe022247 100644
--- a/pkgs/by-name/ha/hamlib_4/package.nix
+++ b/pkgs/by-name/ha/hamlib_4/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   perl,
   swig,
+  autoreconfHook,
   gd,
   ncurses,
   python311,
@@ -23,11 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hamlib";
-  version = "4.6.2";
+  version = "4.7.1";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/hamlib/hamlib-${finalAttrs.version}.tar.gz";
-    hash = "sha256-sqxz9E3RFh6V/e5slSdhRHV2R7+S1/2zae4v5B7Ueug=";
+  src = fetchFromGitHub {
+    owner = "Hamlib";
+    repo = "Hamlib";
+    tag = finalAttrs.version;
+    hash = "sha256-nI8gDACxlci2Q9V2W4D1DYDUL74JwlCs+qyyNkXOPu4=";
   };
 
   strictDeps = true;
@@ -36,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     swig
     pkg-config
     libtool
+    autoreconfHook
   ]
   ++ lib.optionals pythonBindings [ python3 ]
   ++ lib.optionals tclBindings [ tcl ]
@@ -78,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl2Plus
     ];
     homepage = "https://hamlib.sourceforge.net";
-    maintainers = with lib.maintainers; [ relrod ];
+    maintainers = with lib.maintainers; [
+      relrod
+      fstracke
+    ];
     platforms = with lib.platforms; unix;
   };
 })
