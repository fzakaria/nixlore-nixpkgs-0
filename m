From: "mx6436" <mx6436@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sjmcl: init at 1.1.0
Date: Wed, 20 May 2026 23:14:36 +0000
Message-ID: <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
In-Reply-To: <522416@nixpkgs.nixlore.dev>
References: <522416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522416/commits/4feb94fe96b5ae02fcd65eede813111e4af999c5
X-GitHub-Login: mx6436
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjmcl-unwrapped/package.nix |  64 ++++++++++
 pkgs/by-name/sj/sjmcl/package.nix           | 126 ++++++++++++++++++++
 2 files changed, 190 insertions(+)
 create mode 100644 pkgs/by-name/sj/sjmcl-unwrapped/package.nix
 create mode 100644 pkgs/by-name/sj/sjmcl/package.nix

diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
new file mode 100644
index 000000000000..fcf29ec35004
--- /dev/null
+++ b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  cargo-tauri,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_1,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sjmcl-unwrapped";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "UNIkeEN";
+    repo = "SJMCL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cwZRQjSo5lzSjX2lpLhcSuvdiTLhMTcXQhnk340+0yY=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-r4W4gjx0Y8o7iR1ififDATgZmpXhNRksgkCLd8iOJXI=";
+  };
+
+  cargoHash = "sha256-jUebQ3uIoe7mT8fRqEsofq1sxT8EBRB3CUJ2Ac6XEt8=";
+  cargoRoot = "src-tauri";
+
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoTestFlags = [
+    # skip doctests (doc examples are not compilable code)
+    "--lib"
+    "--bins"
+    "--tests"
+  ];
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    webkitgtk_4_1
+  ];
+
+  meta = {
+    description = "Open source Minecraft launcher designed by SJTU Minecraft Club";
+    homepage = "https://mc.sjtu.cn/sjmcl";
+    changelog = "https://github.com/UNIkeEN/SJMCL/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mx6436 ];
+    mainProgram = "SJMCL";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
new file mode 100644
index 000000000000..4e0f5e951e7d
--- /dev/null
+++ b/pkgs/by-name/sj/sjmcl/package.nix
@@ -0,0 +1,126 @@
+{
+  addDriverRunpath,
+  alsa-lib,
+  desktop-file-utils,
+  flite,
+  gamemode,
+  glfw3-minecraft,
+  glib-networking,
+  jdk17,
+  jdk21,
+  jdk25,
+  jdk8,
+  lib,
+  libGL,
+  libjack2,
+  libpulseaudio,
+  libusb1,
+  libx11,
+  libxcursor,
+  libxext,
+  libxrandr,
+  libxxf86vm,
+  openal,
+  pciutils,
+  pipewire,
+  sjmcl-unwrapped,
+  stdenv,
+  symlinkJoin,
+  udev,
+  vulkan-loader,
+  wrapGAppsHook3,
+  xrandr,
+
+  additionalLibs ? [ ],
+  additionalPrograms ? [ ],
+  jdks ? [
+    jdk25
+    jdk21
+    jdk17
+    jdk8
+  ],
+}:
+
+let
+
+  runtimeLibs = [
+    # openal
+    alsa-lib
+    libjack2
+    libpulseaudio
+    openal
+    pipewire
+
+    # glfw
+    glfw3-minecraft
+    libGL
+    libx11
+    libxcursor
+    libxext
+    libxrandr
+    libxxf86vm
+
+    addDriverRunpath.driverLink
+    flite # narrator support
+    gamemode.lib # gamemode support
+    glib-networking # Tauri
+    (lib.getLib stdenv.cc.cc) # lwjgl
+    libusb1 # controller support
+    udev # oshi
+    vulkan-loader # VulkanMod's lwjgl
+  ]
+  ++ additionalLibs;
+
+  runtimePrograms = [
+    desktop-file-utils # Tauri
+    pciutils # need lspci
+    xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+  ]
+  ++ additionalPrograms;
+
+in
+
+symlinkJoin {
+  pname = "sjmcl";
+  inherit (sjmcl-unwrapped) version;
+
+  paths = [ sjmcl-unwrapped ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+  ];
+
+  postBuild = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${lib.makeBinPath jdks}
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        --set-default APPIMAGE SJMCL
+        --set LD_LIBRARY_PATH ${lib.makeLibraryPath runtimeLibs}
+        --prefix PATH : ${lib.makeBinPath runtimePrograms}
+      ''}
+    )
+
+    glibPostInstallHook
+    gappsWrapperArgsHook
+    wrapGAppsHook
+  '';
+
+  meta = {
+    inherit (sjmcl-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
