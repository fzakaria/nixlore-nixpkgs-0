From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrct2: 0.5.7 -> 0.5.8
Date: Mon, 07 Dec 2026 01:39:42 +0000
Message-ID: <598545.patch.ac9acdac4ea6@nixpkgs.nixlore.dev>
In-Reply-To: <598545@nixpkgs.nixlore.dev>
References: <598545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598545/commits/ac9acdac4ea6a58f845fa54c206180d19231d8b2
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenRCT2/OpenRCT2/releases/tag/v0.5.8
https://github.com/OpenRCT2/OpenRCT2/compare/v0.5.7...v0.5.8
---
 pkgs/by-name/op/openrct2/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index f75fa94b9548..6e9ad63efa10 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
-  fetchpatch,
   SDL2,
   cmake,
   curl,
@@ -38,7 +37,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openrct2";
-  version = "0.5.7";
+  version = "0.5.8";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -47,18 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "OpenRCT2";
     repo = "OpenRCT2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pGBxQh4T0+zAj7ju8cP55HxW7wGpl5wyalf66VcIDxA=";
+    hash = "sha256-/NdnDNqeDpeJro7UDArrRxBysT5kkF6gKfWvXTana1c=";
   };
 
-  patches = [
-    # CMake 4.5 rejects the extra arguments to install(CODE)
-    (fetchpatch {
-      name = "remove-unused-bundle-install-parameters.patch";
-      url = "https://github.com/OpenRCT2/OpenRCT2/commit/8b5cd8b35c26231afb86b59821381ac87acb12c8.patch";
-      hash = "sha256-xrH3sSXxWt3HSSRQHxeljUOONrxqvHvPyaJHi5ITDzg=";
-    })
-  ];
-
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # MACOS_BUNDLE (to build a .APP) is tied to MACOS_USE_DEPENDENCIES by default.
     # Decouple the two variables so that we can use resources downloaded from Nix.
@@ -200,7 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
   assets = {
     objects = fetchurl {
       url = "https://github.com/OpenRCT2/objects/releases/download/v${finalAttrs.objectsVersion}/objects.zip";
-      hash = "sha256-lJvuXKyelBvmO7kjt5JzilB8FVpv6nPtqwsjvt4h0wI=";
+      hash = "sha256-MlKlVjTblA68od9sjh8061N4TXfY7ZnWaPRhMZZUDE8=";
     };
     openmusic = fetchurl {
       url = "https://github.com/OpenRCT2/OpenMusic/releases/download/v${finalAttrs.openmusicVersion}/openmusic.zip";
@@ -212,7 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
     replays = fetchurl {
       url = "https://github.com/OpenRCT2/replays/releases/download/v${finalAttrs.replaysVersion}/replays.zip";
-      hash = "sha256-wyyT/qR5xh6Mz596/glUFoCmODNg85zWdCDCTX9zlJA=";
+      hash = "sha256-uizF4O8ASZQHCpz/ylqfB2MJOsmTt7qNB3fBIHd44Xc=";
     };
     title-sequences = fetchurl {
       url = "https://github.com/OpenRCT2/title-sequences/releases/download/v${finalAttrs.titleSequencesVersion}/title-sequences.zip";
@@ -220,10 +210,10 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  objectsVersion = "1.8.0";
+  objectsVersion = "1.8.1";
   openmusicVersion = "1.6.1";
   opensfxVersion = "1.0.6";
-  replaysVersion = "0.0.97";
+  replaysVersion = "0.0.99";
   titleSequencesVersion = "0.5.6";
 
   postUnpack = ''
