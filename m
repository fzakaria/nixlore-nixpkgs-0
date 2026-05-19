From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] endless-sky: full darwin support
Date: Tue, 19 May 2026 20:40:32 +0000
Message-ID: <522056.patch.5f4f745104cd@nixpkgs.nixlore.dev>
In-Reply-To: <522056@nixpkgs.nixlore.dev>
References: <522056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522056/commits/5f4f745104cddc7fa223627a28c441075ce8b5ad
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/package.nix | 61 ++++++++++++++++++++-----
 1 file changed, 50 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index 2ee41e32bb33..038294f7d0a4 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -16,6 +16,8 @@
   libmad,
   libuuid,
   minizip,
+  libicns,
+  apple-sdk_15,
   nix-update-script,
 }:
 
@@ -30,23 +32,44 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QXLIHAAdpK6lvKv0471KsiB+B06RKUfYoUNYKi8NAlg=";
   };
 
-  patches = [
+  patches = lib.optionals stdenv.hostPlatform.isLinux [
     ./fixes.patch
   ];
 
-  postPatch = ''
-    # the trailing slash is important!!
-    # endless sky naively joins the paths with string concatenation
-    # so it's essential that there be a trailing slash on the resources path
-    substituteInPlace source/Files.cpp \
-      --replace-fail '%NIXPKGS_RESOURCES_PATH%' "$out/share/games/endless-sky/"
-  '';
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      # the trailing slash is important!!
+      # endless sky naively joins the paths with string concatenation
+      # so it's essential that there be a trailing slash on the resources path
+      substituteInPlace source/Files.cpp \
+        --replace-fail '%NIXPKGS_RESOURCES_PATH%' "$out/share/games/endless-sky/"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # iconutil is a macOS SDK tool unavailable in the nix sandbox;
+      # replace with png2icns from libicns for equivalent icns generation
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'iconutil -c icns -o icons/endless-sky.icns icons/endless-sky.iconset' \
+          'png2icns icons/endless-sky.icns icons/endless-sky.iconset/icon_16x16.png icons/endless-sky.iconset/icon_32x32.png icons/endless-sky.iconset/icon_128x128.png icons/endless-sky.iconset/icon_256x256.png icons/endless-sky.iconset/icon_512x512.png'
+
+      # cmake's find_path(UUID_INCLUDE uuid/uuid.h) resolves to
+      # Kernel.framework/Headers and adds it with -I, shadowing libcxx's
+      # stddef.h. uuid/uuid.h is already in usr/include/uuid/ via the SDK
+      # sysroot, so no explicit include dir is needed.
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'target_include_directories(ExternalLibraries INTERFACE "''${UUID_INCLUDE}")' \
+          ""
+    '';
 
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
     cmake
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libicns
   ];
 
   buildInputs = [
@@ -55,15 +78,31 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libjpeg
     libogg
-    libx11
     flac
-    glew
     openal
     libmad
-    libuuid
     minizip
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    glew
+    libuuid
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeBool "ES_USE_VCPKG" false)
+    (lib.cmakeBool "ES_CREATE_BUNDLE" true)
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications" "$out/bin"
+    mv "$out/Endless Sky.app" "$out/Applications/"
+    ln -s "$out/Applications/Endless Sky.app/Contents/MacOS/Endless Sky" "$out/bin/endless-sky"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
