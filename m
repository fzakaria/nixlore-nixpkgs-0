From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glaze: deprecate stale interop option
Date: Wed, 15 Jul 2026 21:08:19 +0000
Message-ID: <542366.patch.2c93b0ebf8d6@nixpkgs.nixlore.dev>
In-Reply-To: <542366@nixpkgs.nixlore.dev>
References: <542366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542366/commits/2c93b0ebf8d61870f5c3d6ccc65a3b90b4f5c9eb
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed the experimental FFI interop implementation and
glaze_BUILD_INTEROP in version 6.0.0. Passing the option to Glaze 8.0.0 has no
effect and only leaves an unused CMake variable, so stop forwarding the flag.

Dropping the argument outright would break out-of-tree
`glaze.override { enableInterop = ...; }` with an "unexpected argument" eval
error, so keep it as a null-defaulted vestige that warns when set. Remove it
after 26.05.

Assisted-by: codex with gpt-5.6-sol-high
Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/by-name/gl/glaze/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
index 8fb7a07acfff..9f64c19d8dfa 100644
--- a/pkgs/by-name/gl/glaze/package.nix
+++ b/pkgs/by-name/gl/glaze/package.nix
@@ -6,9 +6,17 @@
   openssl,
   enableSIMD ? stdenv.hostPlatform.avx2Support,
   enableSSL ? false,
-  enableInterop ? true,
+  # Deprecated, remove after 26.05
+  enableInterop ? null,
 }:
 
+assert lib.warnIf (enableInterop != null) ''
+  glaze: `enableInterop` no longer has any effect and will be removed. Upstream
+  dropped the experimental FFI interop implementation and the
+  `glaze_BUILD_INTEROP` CMake option in 6.0.0, so please drop it from your
+  override.
+'' true;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "glaze";
   version = "8.0.0";
@@ -27,7 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "glaze_DISABLE_SIMD_WHEN_SUPPORTED" (!enableSIMD))
     (lib.cmakeBool "glaze_ENABLE_SSL" enableSSL)
-    (lib.cmakeBool "glaze_BUILD_INTEROP" enableInterop)
     (lib.cmakeBool "glaze_ENABLE_FUZZING" (!stdenv.hostPlatform.isMusl))
   ];
 
