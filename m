From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glaze: disable SSL support by default
Date: Wed, 15 Jul 2026 21:08:18 +0000
Message-ID: <542366.patch.6adaa4730dcf@nixpkgs.nixlore.dev>
In-Reply-To: <542366@nixpkgs.nixlore.dev>
References: <542366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542366/commits/6adaa4730dcf02697a4b41ac9dbaa5c75048ad84
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glaze is primarily a header-only serialization library, and upstream leaves glaze_ENABLE_SSL disabled by default. Enabling it changes the public CMake interface and propagates GLZ_ENABLE_SSL plus OpenSSL link dependencies to every consumer, including packages that only use serialization.

Make SSL support opt-in and remove the now-redundant overrides from hyprshutdown and termbench-pro.

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/by-name/gl/glaze/package.nix         | 2 +-
 pkgs/by-name/hy/hyprshutdown/package.nix  | 2 +-
 pkgs/by-name/te/termbench-pro/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
index b87d466bcdf1..8fb7a07acfff 100644
--- a/pkgs/by-name/gl/glaze/package.nix
+++ b/pkgs/by-name/gl/glaze/package.nix
@@ -5,7 +5,7 @@
   cmake,
   openssl,
   enableSIMD ? stdenv.hostPlatform.avx2Support,
-  enableSSL ? true,
+  enableSSL ? false,
   enableInterop ? true,
 }:
 
diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
index b1da70e88410..c2e3f554f972 100644
--- a/pkgs/by-name/hy/hyprshutdown/package.nix
+++ b/pkgs/by-name/hy/hyprshutdown/package.nix
@@ -40,7 +40,7 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     aquamarine
     hyprgraphics
     cairo
-    (glaze.override { enableSSL = false; })
+    glaze
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/te/termbench-pro/package.nix b/pkgs/by-name/te/termbench-pro/package.nix
index 99f4bb29a714..fb6b4d2d5a8a 100644
--- a/pkgs/by-name/te/termbench-pro/package.nix
+++ b/pkgs/by-name/te/termbench-pro/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     fmt
-    (glaze.override { enableSSL = false; })
+    glaze
   ];
 
   installPhase = ''
