From: "mx6436" <mx6436@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sjmcl: init at 1.0.0
Date: Thu, 07 May 2026 06:46:47 +0000
Message-ID: <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
In-Reply-To: <517564@nixpkgs.nixlore.dev>
References: <517564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517564/commits/07f2e7cc4afc5562195fc7f7f8fce6741ca18233
X-GitHub-Login: mx6436
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjmcl-unwrapped/package.nix |  68 +++++++++++
 pkgs/by-name/sj/sjmcl/package.nix           | 126 ++++++++++++++++++++
 2 files changed, 194 insertions(+)
 create mode 100644 pkgs/by-name/sj/sjmcl-unwrapped/package.nix
 create mode 100644 pkgs/by-name/sj/sjmcl/package.nix

diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
new file mode 100644
index 000000000000..8e7a056ddd04
--- /dev/null
+++ b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  cargo-tauri,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_1,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sjmcl-unwrapped";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "UNIkeEN";
+    repo = "SJMCL";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+Ok+AuPvn1OSL6lBGd3x4AIOvjc2YAExUM8RmCydfck=";
+  };
+
+  cargoHash = "sha256-cn2xpMshREAmHfV0Lv4cSXwctzSNLk9AR4a50xu0j7E=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-tP8qJc/e2pVK7XbUWoAGIbhrKN8MnWEwKCodfBBC2bU=";
+  };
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
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoTestFlags = [
+    # skip doctests (doc examples are not compilable code)
+    "--lib"
+    "--bins"
+    "--tests"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Minecraft launcher from SJTU Minecraft Club";
+    homepage = "https://mc.sjtu.cn/sjmcl";
+    changelog = "https://github.com/UNIkeEN/SJMCL/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mx6436 ];
+    mainProgram = "SJMCL";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
new file mode 100644
index 000000000000..b9c099754da3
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
+    flite # narrator support
+    gamemode.lib # gamemode support
+    glib-networking # Tauri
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
+  # breaks symlinkJoin
+  # https://github.com/NixOS/nixpkgs/pull/510526
+  # __structuredAttrs = true;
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
+        --set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}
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
