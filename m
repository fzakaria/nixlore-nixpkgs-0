From: "Damiano" <damianoshushku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] affinity: simplify source declaration and fixed indetation using treefmt
Date: Fri, 28 Nov 2025 09:00:28 +0000
Message-ID: <465881.patch.83651dd351bf@nixpkgs.nixlore.dev>
In-Reply-To: <465881@nixpkgs.nixlore.dev>
References: <465881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465881/commits/83651dd351bf16732ed9b5458b6ee74864e19a25
X-GitHub-Login: D3M1S22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affinity/package.nix | 32 +++++++++++++---------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/af/affinity/package.nix b/pkgs/by-name/af/affinity/package.nix
index e1ec84849266..48c8c578d749 100644
--- a/pkgs/by-name/af/affinity/package.nix
+++ b/pkgs/by-name/af/affinity/package.nix
@@ -1,26 +1,25 @@
-{ lib, stdenv, fetchurl, undmg}:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  undmg,
+}:
 
 let
   # Binary DMGs for each Darwin arch
-  sources = {
-    x86_64-darwin = fetchurl {
-      url  = "https://downloads.affinity.studio/Affinity.dmg";
-      hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
-    };
-
-    aarch64-darwin = fetchurl {
-      url  = "https://downloads.affinity.studio/Affinity.dmg";
-      hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
-    };
+  macOSDmg = fetchurl {
+    url = "https://downloads.affinity.studio/Affinity.dmg";
+    hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
   };
+
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname   = "affinity";
+  pname = "affinity";
   version = "3.0.1";
 
   # Pick the right DMG for the current platform
   # Using this system allows a future multi-platform build if needed
-  src = sources.${stdenv.hostPlatform.system};
+  src = macOSDmg;
 
   # Needed to unpack .dmg
   nativeBuildInputs = [ undmg ];
@@ -30,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
   ## Needs to be adjusted if Affinity releases separate builds per architecture
   ## For now, linux builds are not available, so we use the same DMG for both archs
 
-
   # Let the default unpackPhase handle the DMG using undmg.
   # We only override installPhase.
   installPhase = ''
@@ -54,9 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Affinity all-in-one creative app";
-    homepage    = "https://www.affinity.studio";
-    license     = licenses.unfree;
-    platforms   = platforms.darwin; # Affinity is only available for macOS at this time
+    homepage = "https://www.affinity.studio";
+    license = licenses.unfree;
+    platforms = platforms.darwin; # Affinity is only available for macOS at this time
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ demis ];
     mainProgram = "affinity";
