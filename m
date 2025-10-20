From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] art-standalone: add vixl for arm platform support
Date: Mon, 20 Oct 2025 10:15:03 +0000
Message-ID: <453809.patch.1abc1864c72d@nixpkgs.nixlore.dev>
In-Reply-To: <453809@nixpkgs.nixlore.dev>
References: <453809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453809/commits/1abc1864c72ddbe7889dfa03e1cdd311c3b4691f
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/art-standalone/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/art-standalone/package.nix b/pkgs/by-name/ar/art-standalone/package.nix
index 9b4434f9876b..b5d0c3275a5d 100644
--- a/pkgs/by-name/ar/art-standalone/package.nix
+++ b/pkgs/by-name/ar/art-standalone/package.nix
@@ -16,6 +16,7 @@
   openssl,
   libbsd,
   lz4,
+  vixl,
   runtimeShell,
   libpng,
   makeWrapper,
@@ -42,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
     substituteInPlace build/core/config.mk build/core/main.mk \
       --replace-fail "/bin/bash" "${runtimeShell}"
+    substituteInPlace art/build/Android.common_build.mk \
+      --replace-fail "/usr/include/vixl" "${vixl}/include/vixl"
   '';
 
   enableParallelBuilding = true;
@@ -65,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     lz4
     openssl
+    vixl
     (wolfssl.overrideAttrs (oldAttrs: {
       configureFlags = oldAttrs.configureFlags ++ [
         "--enable-jni"
@@ -99,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/android_translation_layer/art_standalone";
     # No license specified yet
     license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ onny ];
   };
 })
