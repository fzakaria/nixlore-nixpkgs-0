From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtheora: apply ARMv7 conditionals to all 32-bit ARM
Date: Fri, 24 Oct 2025 02:16:56 +0000
Message-ID: <455107.patch.42454e57de54@nixpkgs.nixlore.dev>
In-Reply-To: <455107@nixpkgs.nixlore.dev>
References: <455107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455107/commits/42454e57de5487e63b162edc61505810b3971194
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

armv6l (and presumably armv5tel) have the same problems as armv7l, so
change the conditional from isArmv7 to isAarch32.

Fixes building ffmpeg on armv6l.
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
