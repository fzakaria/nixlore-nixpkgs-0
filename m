From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] angle: fix dylib path names on darwin
Date: Fri, 05 Jun 2026 21:54:48 +0000
Message-ID: <528602.patch.ac3ddf45f6cd@nixpkgs.nixlore.dev>
In-Reply-To: <528602@nixpkgs.nixlore.dev>
References: <528602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528602/commits/ac3ddf45f6cd470a5b95fcdf0be95a0b81931d97
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index ea19de2455bc..92913aa506a0 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -17,6 +17,7 @@
   pciutils,
   libGL,
   apple-sdk_15,
+  fixDarwinDylibNames,
   xcbuild,
 }:
 let
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     llvmPackages.bintools
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
     xcbuild
   ];
 
@@ -100,6 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
     "treat_warnings_as_errors=false"
   ];
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+
   patches = [
     # https://issues.chromium.org/issues/432275627
     # https://chromium-review.googlesource.com/c/chromium/src/+/6761936/2/build/config/compiler/BUILD.gn
@@ -175,6 +179,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool \
+        -change ./libGLESv2.dylib \
+        $out/lib/libGLESv2.dylib \
+        $out/lib/libGLESv1_CM.dylib
+  '';
+
   meta = {
     description = "Conformant OpenGL ES implementation for Windows, Mac, Linux, iOS and Android";
     longDescription = ''
