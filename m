From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ladybird: 0-unstable-2025-12-03 -> 0-unstable-2025-12-24
Date: Mon, 05 Jan 2026 14:24:37 +0000
Message-ID: <477169.patch.51370dc061e1@nixpkgs.nixlore.dev>
In-Reply-To: <477169@nixpkgs.nixlore.dev>
References: <477169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477169/commits/51370dc061e14586e6e5710f0046893634839c81
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eabf39bb96b25f1b0e9c7e785163ae4b4e3b2324)
---
 pkgs/by-name/la/ladybird/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 3bbb4abb2fe8..382894ea6d2b 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   unicode-emoji,
   unicode-character-database,
   unicode-idna,
@@ -29,17 +30,18 @@
   unstableGitUpdater,
   libtommath,
   sdl3,
+  icu78,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2025-12-03";
+  version = "0-unstable-2025-12-24";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "9b4d9966da96b7f6421b59eb0adfe90d484ee920";
-    hash = "sha256-dqTxW1ENc3k9pk8z2BFPsVJVren9ZkFovKKhNAcs1eo=";
+    rev = "5b4341996b2d22e549f0bc6f749b188e5014847f";
+    hash = "sha256-EVP8OoFqOySAhy02nQpc4CKYCV/rPW87pjMxb/IdBxM=";
   };
 
   postPatch = ''
@@ -100,8 +102,17 @@ stdenv.mkDerivation (finalAttrs: {
         # Remove when/if this gets upstreamed in skia.
         "extra_cflags+=[\"-DSKCMS_API=[[gnu::visibility(\\\"default\\\")]]\"]"
       ];
+      # Ladybird depends on the vcpkg-packaged version of skia,
+      # which includes this patch that exposes deprecated interfaces.
+      patches = prev.patches or [ ] ++ [
+        (fetchpatch {
+          url = "https://github.com/microsoft/vcpkg/raw/64e1fbee7d9f40eab5d112aaff648c4dcffe9e47/ports/skia/skpath-enable-edit-methods.patch";
+          hash = "sha256-r5+HqSjACINn8igXqBANQsq0K+fn+Ut8L2VRs40FkTM=";
+        })
+      ];
     }))
     woff2
+    icu78
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux [
     libpulseaudio.dev
@@ -114,6 +125,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Disable network operations
     "-DLADYBIRD_CACHE_DIR=Caches"
     "-DENABLE_NETWORK_DOWNLOADS=OFF"
+    # Ladybird requires icu 78, but without this flag the default icu
+    # from other dependencies gets picked up instead.
+    (lib.cmakeFeature "ICU_ROOT" (toString icu78.dev))
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
