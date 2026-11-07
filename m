From: "rohan879" <rohanshah120603@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] herdr-desktop: fix build with system libs
Date: Sat, 07 Nov 2026 19:13:52 +0000
Message-ID: <584646.patch.2d02af8e2df9@nixpkgs.nixlore.dev>
In-Reply-To: <584646@nixpkgs.nixlore.dev>
References: <584646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584646/commits/2d02af8e2df9a439915140f4d31b732e176b0ea2
X-GitHub-Login: rohan879
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #537108, cargoSetupHook sets ZSTD_SYS_USE_PKG_CONFIG=1, so
zstd-sys (pulled in by llrt_compression) links zstd through pkg-config
instead of building its bundled copy. The hook does this on every
platform, so pkg-config moves out of the Linux-only list.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/he/herdr-desktop/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index ef109e4c60b1..c79d90c7ac92 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -13,6 +13,7 @@
   freetype,
   libxcb,
   libxkbcommon,
+  zstd,
   libGL,
   wayland,
   vulkan-loader,
@@ -60,10 +61,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.bindgenHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    pkg-config
     # ghostty-sys runs bindgen with clang's builtin headers when clang is on
     # PATH; otherwise it uses Zig's, and bindgen then finds no stdint.h.
     clang
@@ -72,7 +73,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Ghostty combines its static archives with Apple's `libtool -static`.
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     fontconfig
     freetype
     libxcb
