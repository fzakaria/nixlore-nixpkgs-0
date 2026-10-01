From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: fix darwin build
Date: Thu, 01 Oct 2026 06:39:39 +0000
Message-ID: <568908.patch.62c00be3d23f@nixpkgs.nixlore.dev>
In-Reply-To: <568908@nixpkgs.nixlore.dev>
References: <568908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568908/commits/62c00be3d23f0ca776e380cfa0ab0cb5792b0704
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/su/sunshine/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index dd2de603031b..9f090bdb6c38 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -151,6 +151,11 @@ stdenv'.mkDerivation (finalAttrs: {
 
     substituteInPlace packaging/linux/app-dev.lizardbyte.app.Sunshine.service.in \
       --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
+  ''
+  # std::jthread works without -fexperimental-library, which fails to link libc++experimental
+  + lib.optionalString isDarwin ''
+    substituteInPlace cmake/compile_definitions/common.cmake \
+      --replace-fail 'if(APPLE OR CMAKE_SYSTEM_NAME STREQUAL "FreeBSD")' 'if(CMAKE_SYSTEM_NAME STREQUAL "FreeBSD")'
   '';
 
   nativeBuildInputs = [
@@ -163,11 +168,11 @@ stdenv'.mkDerivation (finalAttrs: {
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
@@ -184,6 +189,8 @@ stdenv'.mkDerivation (finalAttrs: {
     nlohmann_json
     openssl
     libopus
+    qt6.qtbase
+    qt6.qtsvg
   ]
   ++ lib.optionals isLinux [
     avahi
@@ -218,8 +225,6 @@ stdenv'.mkDerivation (finalAttrs: {
     svt-av1
     vulkan-loader
     pipewire
-    qt6.qtbase
-    qt6.qtsvg
     libnotify
   ]
   ++ lib.optionals cudaSupport [
@@ -298,7 +303,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  postFixup = lib.optionalString isLinux ''
+  postFixup = ''
     wrapProgram $out/bin/sunshine \
       "''${qtWrapperArgs[@]}" \
       ${lib.optionalString cudaSupport "--set LD_LIBRARY_PATH ${lib.makeLibraryPath [ vulkan-loader ]}"}
