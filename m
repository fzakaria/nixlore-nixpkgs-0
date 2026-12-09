From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dxvk_1: rename `enableMoltenVKCompat` to `enableDarwinCompat`
Date: Wed, 09 Dec 2026 18:41:37 +0000
Message-ID: <599963.patch.e93b112d8378@nixpkgs.nixlore.dev>
In-Reply-To: <599963@nixpkgs.nixlore.dev>
References: <599963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599963/commits/e93b112d8378514dc25df65c180499fd7130b5d9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Darwin can use KosmicKrisp, this name makes more sense.
---
 pkgs/by-name/dx/dxvk/package.nix   | 4 ++--
 pkgs/by-name/dx/dxvk_1/package.nix | 3 +--
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk/package.nix b/pkgs/by-name/dx/dxvk/package.nix
index 65a1a3ebe2cf..c735ce12b459 100644
--- a/pkgs/by-name/dx/dxvk/package.nix
+++ b/pkgs/by-name/dx/dxvk/package.nix
@@ -24,13 +24,13 @@ stdenvNoCC.mkDerivation (
 
     dxvk32 =
       if stdenvNoCC.hostPlatform.isDarwin then
-        pkgsMingw32.dxvk_1.override { enableMoltenVKCompat = true; }
+        pkgsMingw32.dxvk_1.override { enableDarwinCompat = true; }
       else
         pkgsMingw32.dxvk_3;
 
     dxvk64 =
       if stdenvNoCC.hostPlatform.isDarwin then
-        pkgsMingwW64.dxvk_1.override { enableMoltenVKCompat = true; }
+        pkgsMingwW64.dxvk_1.override { enableDarwinCompat = true; }
       else
         pkgsMingwW64.dxvk_3;
   in
diff --git a/pkgs/by-name/dx/dxvk_1/package.nix b/pkgs/by-name/dx/dxvk_1/package.nix
index 756477063053..619347e12ab3 100644
--- a/pkgs/by-name/dx/dxvk_1/package.nix
+++ b/pkgs/by-name/dx/dxvk_1/package.nix
@@ -7,7 +7,7 @@
   meson,
   ninja,
   windows,
-  enableMoltenVKCompat ? false,
+  enableDarwinCompat ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Fixes errors building with GCC 14.
     ./patches/0001-gcc14-compat.patch
   ]
-  ++ lib.optionals enableMoltenVKCompat [
   ++ lib.optionals enableDarwinCompat [
     # Patch DXVK to work with KosmicKrisp even though it doesn’t support some required features.
     ./patches/0002-darwin-dxvk-compat.patch
