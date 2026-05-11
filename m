From: "Ben Botwin" <ben.botwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] odin: added option to include wgpu-native, patch odin for our version, and symlink it to where odin expects
Date: Mon, 11 May 2026 07:00:28 +0000
Message-ID: <518950.patch.d3df216b9cb2@nixpkgs.nixlore.dev>
In-Reply-To: <518950@nixpkgs.nixlore.dev>
References: <518950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518950/commits/d3df216b9cb23163506bd7ec641e990bc8dd5b9c
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 2e4f6bdb0560..98f8edf8c523 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -5,11 +5,23 @@
   makeBinaryWrapper,
   which,
   nix-update-script,
+  wgpu-native,
+  enableWgpu ? true, #currently only available for x86_64-linux
 }:
 
 let
   llvmPackages = llvmPackages_18;
   inherit (llvmPackages) stdenv;
+  wgpu = wgpu-native.overrideAttrs (oldAttrs: rec {
+    version = "29.0.0.0";
+    src = fetchFromGitHub {
+      owner = "gfx-rs";
+      repo = "wgpu-native";
+      tag = "v${version}";
+      hash = "sha256-XOT6Wx5TfbFzwcSjoyqUwv7mbN0RShaMf99qADmCKxg=";
+      fetchSubmodules = true;
+    };
+  });
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
@@ -42,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r vendor/raylib/{linux,macos,macos-arm64,wasm,windows}
 
     patchShebangs --build build_odin.sh
+  ''
+  + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux" && enableWgpu) ''
+        ${lib.optionalString (!stdenv.hostPlatform.isStatic)
+          "substituteInPlace vendor/wgpu/wgpu.odin --replace-fail \"#config(WGPU_SHARED, false)\" \"#config(WGPU_SHARED, true)\""
+        }
   '';
 
   env.LLVM_CONFIG = lib.getExe' llvmPackages.llvm.dev "llvm-config";
@@ -64,6 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share
     cp -r {base,core,vendor,shared} $out/share
 
+    ${lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux" && enableWgpu) ''
+      mkdir -p $out/share/vendor/wgpu/lib/wgpu-linux-x86_64-release/lib
+      ln -s ${wgpu}/lib/libwgpu_native.so $out/share/vendor/wgpu/lib/wgpu-linux-x86_64-release/lib/
+    ''}
+
     wrapProgram $out/bin/odin \
       --prefix PATH : ${
         lib.makeBinPath (
