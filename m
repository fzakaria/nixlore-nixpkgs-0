From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtheora: apply ARMv7 conditionals to all 32-bit ARM
Date: Fri, 24 Oct 2025 07:14:32 +0000
Message-ID: <455145.patch.d50239f5cac2@nixpkgs.nixlore.dev>
In-Reply-To: <455145@nixpkgs.nixlore.dev>
References: <455145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455145/commits/d50239f5cac29b77d23f9cda518cbd03c328dce0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

armv6l (and presumably armv5tel) have the same problems as armv7l, so
change the conditional from isArmv7 to isAarch32.

Fixes building ffmpeg on armv6l.

(cherry picked from commit 42454e57de5487e63b162edc61505810b3971194)
---
 pkgs/by-name/li/libtheora/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtheora/package.nix b/pkgs/by-name/li/libtheora/package.nix
index f372aada393a..e23fb1c0cdc5 100644
--- a/pkgs/by-name/li/libtheora/package.nix
+++ b/pkgs/by-name/li/libtheora/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = lib.optionals stdenv.hostPlatform.isMinGW [ ./mingw-remove-export.patch ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isArmv7 ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isAarch32 ''
     patchShebangs lib/arm/arm2gnu.pl
   '';
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     validatePkgConfig
   ]
-  ++ lib.optionals stdenv.hostPlatform.isArmv7 [
+  ++ lib.optionals stdenv.hostPlatform.isAarch32 [
     # Needed to run lib/arm/arm2gnu.pl for ARM assembly optimizations
     perl
   ];
