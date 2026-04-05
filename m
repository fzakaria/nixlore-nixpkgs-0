From: "yuxqiu" <yuxqiu@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lowfi: set ALSA_PLUGIN_DIR
Date: Sun, 05 Apr 2026 04:54:22 +0000
Message-ID: <506870.patch.3f0dd211ac84@nixpkgs.nixlore.dev>
In-Reply-To: <506870@nixpkgs.nixlore.dev>
References: <506870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506870/commits/3f0dd211ac84b788bee01b35ef34922ba6260498
X-GitHub-Login: yuxqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lowfi/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lo/lowfi/package.nix b/pkgs/by-name/lo/lowfi/package.nix
index 5c3d2d6076f8..b9688ab81823 100644
--- a/pkgs/by-name/lo/lowfi/package.nix
+++ b/pkgs/by-name/lo/lowfi/package.nix
@@ -6,6 +6,8 @@
   openssl,
   stdenv,
   alsa-lib,
+  alsa-plugins,
+  makeWrapper,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
+    makeWrapper
   ];
 
   buildInputs = [
@@ -33,8 +36,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
+    alsa-plugins
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/lowfi \
+      --set ALSA_PLUGIN_DIR "${alsa-plugins}/lib/alsa-lib"
+  '';
+
   checkFlags = [
     # Skip this test as it doesn't work in the nix sandbox
     "--skip=tests::tracks::list::download"
