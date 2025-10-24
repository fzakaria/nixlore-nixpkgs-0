From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vkquake: move to by-name
Date: Fri, 24 Oct 2025 15:28:03 +0000
Message-ID: <455269.patch.97f4dd3ef797@nixpkgs.nixlore.dev>
In-Reply-To: <455269@nixpkgs.nixlore.dev>
References: <455269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455269/commits/97f4dd3ef7972117b9e7588c73be662d7c67ac8b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/qu/quakespasm/vulkan.nix | 128 --------------------------
 pkgs/by-name/vk/vkquake/package.nix   | 128 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |   2 -
 3 files changed, 128 insertions(+), 130 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quakespasm/vulkan.nix
 create mode 100644 pkgs/by-name/vk/vkquake/package.nix

diff --git a/pkgs/by-name/qu/quakespasm/vulkan.nix b/pkgs/by-name/qu/quakespasm/vulkan.nix
deleted file mode 100644
index b71f9e69af97..000000000000
--- a/pkgs/by-name/qu/quakespasm/vulkan.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{
-  SDL2,
-  fetchFromGitHub,
-  fetchpatch2,
-  flac,
-  glslang,
-  gzip,
-  lib,
-  libmpg123,
-  libopus,
-  libvorbis,
-  libX11,
-  makeWrapper,
-  meson,
-  moltenvk,
-  ninja,
-  opusfile,
-  pkg-config,
-  stdenv,
-  vulkan-headers,
-  vulkan-loader,
-  copyDesktopItems,
-  makeDesktopItem,
-  spirv-tools,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vkquake";
-  version = "1.32.3.1";
-
-  src = fetchFromGitHub {
-    owner = "Novum";
-    repo = "vkQuake";
-    tag = finalAttrs.version;
-    hash = "sha256-Hsj6LgxlEICI3MMDMCE1KvslYrsYfQPhShpP5kzLCTI=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    glslang
-    spirv-tools
-    meson
-    ninja
-    pkg-config
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    SDL2
-    flac
-    gzip
-    libmpg123
-    libopus
-    libvorbis
-    libX11
-    opusfile
-    vulkan-loader
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    moltenvk
-    vulkan-headers
-  ];
-
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/Novum/vkQuake/pull/809
-      url = "https://github.com/Novum/vkQuake/commit/85ddf2386f15944c26317a763d4044077fc8731f.patch?full_index=1";
-      hash = "sha256-t+atA+ilCwGwLpql5BZO2OF4Xh1KdzRFjOpglTIA/KY=";
-    })
-  ];
-
-  mesonFlags = [ "-Ddo_userdirs=enabled" ];
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
-      "-Wno-error=unused-but-set-variable"
-      "-Wno-error=implicit-const-int-float-conversion"
-    ];
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/bin"
-    cp vkquake "$out/bin"
-
-    install -D ../Misc/vkQuake_256.png "$out/share/icons/hicolor/256x256/apps/vkquake.png"
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      exec = finalAttrs.meta.mainProgram;
-      name = "vkquake";
-      icon = "vkquake";
-      comment = finalAttrs.meta.description;
-      desktopName = "vkQuake";
-      categories = [ "Game" ];
-    })
-  ];
-
-  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    patchelf $out/bin/vkquake \
-      --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
-  '';
-
-  meta = {
-    description = "Vulkan Quake port based on QuakeSpasm";
-    homepage = "https://github.com/Novum/vkQuake";
-    changelog = "https://github.com/Novum/vkQuake/releases";
-    longDescription = ''
-      vkQuake is a Quake 1 port using Vulkan instead of OpenGL for rendering.
-      It is based on the popular QuakeSpasm port and runs all mods compatible with it
-      like Arcane Dimensions or In The Shadows. vkQuake also serves as a Vulkan demo
-      application that shows basic usage of the API. For example it demonstrates render
-      passes & sub passes, pipeline barriers & synchronization, compute shaders, push &
-      specialization constants, CPU/GPU parallelism and memory pooling.
-    '';
-
-    platforms = with lib.platforms; linux ++ darwin;
-    maintainers = with lib.maintainers; [
-      PopeRigby
-      ylh
-    ];
-    mainProgram = "vkquake";
-    license = lib.licenses.gpl2Plus;
-  };
-})
diff --git a/pkgs/by-name/vk/vkquake/package.nix b/pkgs/by-name/vk/vkquake/package.nix
new file mode 100644
index 000000000000..b71f9e69af97
--- /dev/null
+++ b/pkgs/by-name/vk/vkquake/package.nix
@@ -0,0 +1,128 @@
+{
+  SDL2,
+  fetchFromGitHub,
+  fetchpatch2,
+  flac,
+  glslang,
+  gzip,
+  lib,
+  libmpg123,
+  libopus,
+  libvorbis,
+  libX11,
+  makeWrapper,
+  meson,
+  moltenvk,
+  ninja,
+  opusfile,
+  pkg-config,
+  stdenv,
+  vulkan-headers,
+  vulkan-loader,
+  copyDesktopItems,
+  makeDesktopItem,
+  spirv-tools,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vkquake";
+  version = "1.32.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Novum";
+    repo = "vkQuake";
+    tag = finalAttrs.version;
+    hash = "sha256-Hsj6LgxlEICI3MMDMCE1KvslYrsYfQPhShpP5kzLCTI=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    glslang
+    spirv-tools
+    meson
+    ninja
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    SDL2
+    flac
+    gzip
+    libmpg123
+    libopus
+    libvorbis
+    libX11
+    opusfile
+    vulkan-loader
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    moltenvk
+    vulkan-headers
+  ];
+
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/Novum/vkQuake/pull/809
+      url = "https://github.com/Novum/vkQuake/commit/85ddf2386f15944c26317a763d4044077fc8731f.patch?full_index=1";
+      hash = "sha256-t+atA+ilCwGwLpql5BZO2OF4Xh1KdzRFjOpglTIA/KY=";
+    })
+  ];
+
+  mesonFlags = [ "-Ddo_userdirs=enabled" ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
+      "-Wno-error=unused-but-set-variable"
+      "-Wno-error=implicit-const-int-float-conversion"
+    ];
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp vkquake "$out/bin"
+
+    install -D ../Misc/vkQuake_256.png "$out/share/icons/hicolor/256x256/apps/vkquake.png"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      exec = finalAttrs.meta.mainProgram;
+      name = "vkquake";
+      icon = "vkquake";
+      comment = finalAttrs.meta.description;
+      desktopName = "vkQuake";
+      categories = [ "Game" ];
+    })
+  ];
+
+  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    patchelf $out/bin/vkquake \
+      --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
+  '';
+
+  meta = {
+    description = "Vulkan Quake port based on QuakeSpasm";
+    homepage = "https://github.com/Novum/vkQuake";
+    changelog = "https://github.com/Novum/vkQuake/releases";
+    longDescription = ''
+      vkQuake is a Quake 1 port using Vulkan instead of OpenGL for rendering.
+      It is based on the popular QuakeSpasm port and runs all mods compatible with it
+      like Arcane Dimensions or In The Shadows. vkQuake also serves as a Vulkan demo
+      application that shows basic usage of the API. For example it demonstrates render
+      passes & sub passes, pipeline barriers & synchronization, compute shaders, push &
+      specialization constants, CPU/GPU parallelism and memory pooling.
+    '';
+
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [
+      PopeRigby
+      ylh
+    ];
+    mainProgram = "vkquake";
+    license = lib.licenses.gpl2Plus;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc8144c1cfcb..2faee7e207fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13259,8 +13259,6 @@ with pkgs;
     quake3hires
     ;
 
-  vkquake = callPackage ../by-name/qu/quakespasm/vulkan.nix { };
-
   rott-shareware = callPackage ../by-name/ro/rott/package.nix {
     buildShareware = true;
   };
