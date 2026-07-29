From: "dmkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flycast: fix darwin build
Date: Wed, 29 Jul 2026 12:20:29 +0000
Message-ID: <547070.patch.eb780ffedb8a@nixpkgs.nixlore.dev>
In-Reply-To: <547070@nixpkgs.nixlore.dev>
References: <547070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547070/commits/eb780ffedb8a8d79e7624d776dee9daf493c06fa
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-darwin-objective-cxx-pch.patch        | 21 ++++++++++++
 pkgs/by-name/fl/flycast/package.nix           | 32 +++++++++++++++++--
 2 files changed, 50 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/fl/flycast/fix-darwin-objective-cxx-pch.patch

diff --git a/pkgs/by-name/fl/flycast/fix-darwin-objective-cxx-pch.patch b/pkgs/by-name/fl/flycast/fix-darwin-objective-cxx-pch.patch
new file mode 100644
index 000000000000..8ddae93a59fe
--- /dev/null
+++ b/pkgs/by-name/fl/flycast/fix-darwin-objective-cxx-pch.patch
@@ -0,0 +1,21 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 8340288..7660e07 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -35,6 +35,16 @@ if(APPLE)
+ 	set(ZLIB_LIBRARY "-lz" CACHE STRING "Use generic linker flag for Xcode to support multiple SDKs")
+ endif()
+ 
++if(APPLE AND NOT IOS)
++    set_source_files_properties(
++        shell/apple/common/http_client.mm
++        shell/apple/common/util.mm
++        shell/apple/emulator-osx/emulator-osx/SDLApplicationDelegate.mm
++        shell/apple/emulator-osx/emulator-osx/osx-main.mm
++        PROPERTIES SKIP_PRECOMPILE_HEADERS ON
++    )
++endif()
++
+ if(LIBRETRO)
+ 	project(flycast_libretro)
+ else()
diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
index c9ab0cfedf83..79498234f9a2 100644
--- a/pkgs/by-name/fl/flycast/package.nix
+++ b/pkgs/by-name/fl/flycast/package.nix
@@ -15,6 +15,7 @@
   SDL2,
   systemdLibs,
   vulkan-loader,
+  moltenvk,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,6 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    ./fix-darwin-objective-cxx-pch.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -36,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    alsa-lib
     curl
     libao
     libpulseaudio
@@ -44,17 +48,39 @@ stdenv.mkDerivation (finalAttrs: {
     lua
     miniupnpc
     SDL2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
     systemdLibs
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ moltenvk ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        '"$ENV{VULKAN_SDK}/lib/libMoltenVK.dylib"' \
+        '"${moltenvk}/lib/libMoltenVK.dylib"'
+  '';
 
   cmakeFlags = [
     "-DUSE_HOST_SDL=ON"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DUSE_BREAKPAD=OFF"
+    "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
+    "-DZLIB_LIBRARY=" # Unsets broken default for Darwin.
   ];
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/flycast --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    mv "$out/bin/Flycast.app" "$out/Applications/"
+    rm -rf "$out/include" "$out/lib" "$out/bin"
+  '';
+
   meta = {
     homepage = "https://github.com/flyinghead/flycast";
     changelog = "https://github.com/flyinghead/flycast/releases/tag/v${finalAttrs.version}";
