From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] sunshine: fix darwin build
Date: Fri, 25 Sep 2026 21:45:39 +0000
Message-ID: <566972.patch.9ddeb1a5bd3e@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972/commits/9ddeb1a5bd3ee6e819bc6c524209a08e60dae54e
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 62c00be3d23f0ca776e380cfa0ab0cb5792b0704)
---
 pkgs/by-name/su/sunshine/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 5ab604a56198..b153f7371c39 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -153,6 +153,11 @@ stdenv'.mkDerivation (finalAttrs: {
 
     substituteInPlace packaging/linux/app-dev.lizardbyte.app.Sunshine.service.in \
       --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
+  ''
+  # std::jthread works without -fexperimental-library, which fails to link libc++experimental
+  + lib.optionalString isDarwin ''
+    substituteInPlace cmake/compile_definitions/common.cmake \
+      --replace-fail 'if(APPLE OR CMAKE_SYSTEM_NAME STREQUAL "FreeBSD")' 'if(CMAKE_SYSTEM_NAME STREQUAL "FreeBSD")'
   '';
 
   nativeBuildInputs = [
@@ -165,11 +170,11 @@ stdenv'.mkDerivation (finalAttrs: {
       ps.setuptools
     ]))
     makeWrapper
+    qt6.wrapQtAppsHook
   ]
   ++ lib.optionals isLinux [
     wayland-scanner
     shaderc # provides glslc, needed at configure time for shader compilation
-    qt6.wrapQtAppsHook
     # Avoid fighting upstream's usage of vendored ffmpeg libraries
     autoPatchelfHook
   ]
@@ -186,6 +191,8 @@ stdenv'.mkDerivation (finalAttrs: {
     nlohmann_json
     openssl
     libopus
+    qt6.qtbase
+    qt6.qtsvg
   ]
   ++ lib.optionals isLinux [
     avahi
@@ -220,8 +227,6 @@ stdenv'.mkDerivation (finalAttrs: {
     svt-av1
     vulkan-loader
     pipewire
-    qt6.qtbase
-    qt6.qtsvg
     libnotify
   ]
   ++ lib.optionals cudaSupport [
@@ -300,7 +305,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  postFixup = lib.optionalString isLinux ''
+  postFixup = ''
     wrapProgram $out/bin/sunshine \
       "''${qtWrapperArgs[@]}" \
       ${lib.optionalString cudaSupport "--set LD_LIBRARY_PATH ${lib.makeLibraryPath [ vulkan-loader ]}"}
