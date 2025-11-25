From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] added runtime dependencies
Date: Tue, 25 Nov 2025 18:49:00 +0000
Message-ID: <465019.patch.3c4198232fe4@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/3c4198232fe4bb621380d8606c2b041a4814fa4c
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../media_kit_libs_linux_donutware/default.nix   | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
index 382222d6c9f9..1b0aaeb23ce8 100644
--- a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
@@ -1,6 +1,12 @@
 {
   stdenv,
   fetchurl,
+  lib,
+  writeScript,
+  libpulseaudio,
+  libGL,
+  libx11,
+  libgbm,
 }:
 
 { version, src, ... }:
@@ -16,6 +22,16 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
+  setupHook = writeScript "media-kit-libs-linux-setup-hook" ''
+    mediaKitLibsLinuxFixupHook() {
+      runtimeDependencies+=('${lib.getLib libpulseaudio}')
+      runtimeDependencies+=('${lib.getLib libGL}')
+      runtimeDependencies+=('${lib.getLib libx11}')
+      runtimeDependencies+=('${lib.getLib libgbm}')
+    }
+    preFixupHooks+=(mediaKitLibsLinuxFixupHook)
+  '';
+
   postPatch = ''
     sed -i '/download_and_verify(/,/)/{
       /download_and_verify(/c\  execute_process(COMMAND ''${CMAKE_COMMAND} -E copy ${mimalloc} ''${MIMALLOC_ARCHIVE})
