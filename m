From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] warzone2100: add darwin support
Date: Mon, 25 May 2026 02:35:17 +0000
Message-ID: <523847.patch.ec976ddd7fb2@nixpkgs.nixlore.dev>
In-Reply-To: <523847@nixpkgs.nixlore.dev>
References: <523847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523847/commits/ec976ddd7fb25e76beffaf9a9b0885b9f1968c9e
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `which` wrapper was only used by an upstream developer image-generation script and is not needed by the packaged game.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/wa/warzone2100/package.nix | 51 +++++++++++++++++++++++--
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 5e42e12ee4ae..c959ae0b2bf5 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -30,6 +30,8 @@
   protobuf,
   libzip,
 
+  makeBinaryWrapper,
+
   testers,
   warzone2100,
   nixosTests,
@@ -89,9 +91,12 @@ stdenv.mkDerivation (finalAttrs: {
     p7zip
     asciidoctor
     gettext
+    makeBinaryWrapper
     shaderc
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-fobjc-arc";
+
   postPatch =
     let
       cacheContent = lib.generators.toKeyValue { } {
@@ -126,6 +131,10 @@ stdenv.mkDerivation (finalAttrs: {
       # Vulkan-Hpp renamed this generated enum from the C macro spelling.
       substituteInPlace lib/ivis_opengl/gfx_api_vk.cpp \
         --replace-fail 'vk::ColorSpaceKHR::eVkColorspaceSrgbNonlinear' 'vk::ColorSpaceKHR::eSrgbNonlinear'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace src/CMakeLists.txt \
+        --replace-fail 'if(CMAKE_SYSTEM_NAME MATCHES "Darwin")' 'if(FALSE)'
     '';
 
   cmakeFlags = [
@@ -140,12 +149,46 @@ stdenv.mkDerivation (finalAttrs: {
     #
     # Alternatively, we could have set CMAKE_INSTALL_BINDIR to "bin".
     "-DCMAKE_INSTALL_DATAROOTDIR=${placeholder "out"}/share"
-  ];
-
-  postInstall = lib.optionalString withVideos ''
-    ln -sn ${sequences} $out/share/warzone2100/sequences.wz
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin ''
+    -DWZ_ENABLE_BACKEND_VULKAN=OFF
   '';
 
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      appBundle="$out/Applications/Warzone 2100.app"
+      mkdir -p "$appBundle/Contents/MacOS"
+      mkdir -p "$appBundle/Contents/Resources"
+
+      mv "$out/bin/warzone2100" "$appBundle/Contents/MacOS/Warzone 2100"
+
+      ln -s "$out/share/warzone2100" "$appBundle/Contents/Resources/data"
+      ln -s "$out/share/locale" "$appBundle/Contents/Resources/locale"
+      ln -s "$out/share/doc/warzone2100" "$appBundle/Contents/Resources/docs"
+      cp "$NIX_BUILD_TOP/$sourceRoot/platforms/macos/Resources/Warzone.icns" \
+        "$appBundle/Contents/Resources/Warzone.icns"
+
+      plist="$appBundle/Contents/Info.plist"
+      cp "$NIX_BUILD_TOP/$sourceRoot/platforms/macos/Resources/Warzone-Info.plist.in" "$plist"
+      substituteInPlace "$plist" \
+        --replace-fail '$(EXECUTABLE_NAME)' 'Warzone 2100' \
+        --replace-fail '$(PRODUCT_BUNDLE_IDENTIFIER)' 'net.wz2100.Warzone2100' \
+        --replace-fail '$(MACOSX_DEPLOYMENT_TARGET)' '14' \
+        --replace-fail '@WZINFO_CFBundleGetInfoString@' 'Warzone 2100 ${finalAttrs.version}' \
+        --replace-fail '@MAC_VERSION_NUMBER@' '${finalAttrs.version}' \
+        --replace-fail '@MAC_BUILD_NUMBER@' '${finalAttrs.version}' \
+        --replace-fail '@WZINFO_NSHumanReadableCopyright@' 'Copyright The Warzone 2100 Project' \
+        --replace-fail '@VCS_FULL_HASH@' '0000000000000000000000000000000000000000' \
+        --replace-fail '@VCS_SHORT_HASH@' '0000000'
+
+      makeBinaryWrapper \
+        "$appBundle/Contents/MacOS/Warzone 2100" \
+        "$out/bin/warzone2100"
+    ''
+    + lib.optionalString withVideos ''
+      ln -sn ${sequences} $out/share/warzone2100/sequences.wz
+    '';
+
   passthru.tests = {
     version = testers.testVersion {
       package = warzone2100;
