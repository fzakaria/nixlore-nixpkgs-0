From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pineconemc: init at 11.1.1
Date: Wed, 07 Oct 2026 08:17:11 +0000
Message-ID: <571215.patch.0d6890d118b1@nixpkgs.nixlore.dev>
In-Reply-To: <571215@nixpkgs.nixlore.dev>
References: <571215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571215/commits/0d6890d118b19eff49eecae539347ce81190583b
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/pineconemc-unwrapped/package.nix       | 107 ++++++++++++
 pkgs/by-name/pi/pineconemc/package.nix        | 165 ++++++++++++++++++
 2 files changed, 272 insertions(+)
 create mode 100644 pkgs/by-name/pi/pineconemc-unwrapped/package.nix
 create mode 100644 pkgs/by-name/pi/pineconemc/package.nix

diff --git a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
new file mode 100644
index 000000000000..a6b8382a729b
--- /dev/null
+++ b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  cmark,
+  gamemode,
+  jdk17,
+  kdePackages,
+  libarchive,
+  ninja,
+  nix-update-script,
+  qrencode,
+  stripJavaArchivesHook,
+  tomlplusplus,
+  vulkan-headers,
+  zlib,
+  msaClientID ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pineconemc-unwrapped";
+  version = "11.1.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ElyPrismLauncher";
+    repo = "Launcher";
+    tag = finalAttrs.version;
+    # pulls libnbtplusplus (git submodule) at the exact commit the fork pins
+    fetchSubmodules = true;
+    hash = "sha256-0zxviSzoCZkrUu9OZTGQe/+pwyGaklHDZYYeyAquVGw=";
+  };
+
+  # Ensure that instance shortcuts point to our final wrapper, rather than this unwrapped version
+  postPatch = ''
+    substituteInPlace launcher/minecraft/ShortcutUtils.cpp \
+      --replace-fail 'QApplication::applicationFilePath()' 'QProcessEnvironment::systemEnvironment().value("NIX_LAUNCHER_WRAPPER", "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}")'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    ninja
+    kdePackages.extra-cmake-modules
+    jdk17
+    stripJavaArchivesHook
+  ];
+
+  buildInputs = [
+    cmark
+    kdePackages.qtbase
+    kdePackages.qtnetworkauth
+    libarchive
+    qrencode
+    tomlplusplus
+    vulkan-headers
+    zlib
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux gamemode;
+
+  cmakeFlags = [
+    # downstream branding
+    (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nixpkgs")
+    # ECM is a build-time tool, so strictDeps hides it from find_package
+    (lib.cmakeFeature "ECM_DIR" "${kdePackages.extra-cmake-modules}/share/ECM/cmake")
+  ]
+  ++ lib.optionals (msaClientID != null) [
+    (lib.cmakeFeature "Launcher_MSA_CLIENT_ID" (toString msaClientID))
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # we wrap our binary manually
+    (lib.cmakeFeature "INSTALL_BUNDLE" "nodeps")
+    # disable built-in updater
+    (lib.cmakeFeature "MACOSX_SPARKLE_UPDATE_FEED_URL" "''")
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/Applications/")
+    # the ResourceFolderModel file-watcher test fails in the Darwin sandbox
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;ResourceFolderModel")
+  ];
+
+  doCheck = true;
+
+  dontWrapQtApps = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Prism Launcher fork with integrated Ely.by account support";
+    longDescription = ''
+      Allows you to have multiple, separate instances of Minecraft (each with
+      their own mods, texture packs, saves, etc) and helps you manage them and
+      their associated options with a simple interface. This fork adds
+      integrated support for Ely.by accounts.
+    '';
+    homepage = "https://pineconemc.ru/";
+    changelog = "https://github.com/ElyPrismLauncher/Launcher/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "elyprismlauncher";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ sachin-sankar ];
+  };
+})
diff --git a/pkgs/by-name/pi/pineconemc/package.nix b/pkgs/by-name/pi/pineconemc/package.nix
new file mode 100644
index 000000000000..a19f30c7b74d
--- /dev/null
+++ b/pkgs/by-name/pi/pineconemc/package.nix
@@ -0,0 +1,165 @@
+{
+  addDriverRunpath,
+  alsa-lib,
+  flite,
+  gamemode,
+  glfw3-minecraft,
+  jdk17,
+  jdk21,
+  jdk25,
+  jdk8,
+  kdePackages,
+  lib,
+  libGL,
+  libdecor,
+  libjack2,
+  libpulseaudio,
+  libusb1,
+  libx11,
+  libxcursor,
+  libxext,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  libxxf86vm,
+  openal,
+  pciutils,
+  pineconemc-unwrapped,
+  mesa-demos,
+  pipewire,
+  stdenv,
+  symlinkJoin,
+  udev,
+  vulkan-loader,
+  wayland,
+  wrapGAppsHook3,
+  xrandr,
+
+  additionalLibs ? [ ],
+  additionalPrograms ? [ ],
+  controllerSupport ? stdenv.hostPlatform.isLinux,
+  gamemodeSupport ? stdenv.hostPlatform.isLinux,
+  jdks ? [
+    jdk25
+    jdk21
+    jdk17
+    jdk8
+  ],
+  msaClientID ? null,
+  textToSpeechSupport ? stdenv.hostPlatform.isLinux,
+}:
+
+assert lib.assertMsg (
+  controllerSupport -> stdenv.hostPlatform.isLinux
+) "controllerSupport only has an effect on Linux.";
+
+assert lib.assertMsg (
+  textToSpeechSupport -> stdenv.hostPlatform.isLinux
+) "textToSpeechSupport only has an effect on Linux.";
+
+let
+  pineconemc' = pineconemc-unwrapped.override { inherit msaClientID; };
+in
+
+symlinkJoin {
+  pname = "pineconemc";
+  inherit (pineconemc') version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  paths = [ pineconemc' ];
+
+  nativeBuildInputs = [
+    kdePackages.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtimageformats
+    kdePackages.qtsvg
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux kdePackages.qtwayland;
+
+  postBuild = ''
+    # Required for org.gtk.Settings.FileChooser
+    gappsWrapperArgsHook
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+
+    wrapQtAppsHook
+  '';
+
+  qtWrapperArgs =
+    let
+      runtimeLibs = [
+        (lib.getLib stdenv.cc.cc)
+        ## native versions
+        glfw3-minecraft
+        openal
+
+        ## openal
+        alsa-lib
+        libjack2
+        libpulseaudio
+        pipewire
+
+        ## glfw
+        libGL
+        libx11
+        libxcursor
+        libxext
+        libxi
+        libxrandr
+        libxxf86vm
+        wayland
+        libdecor
+        libxkbcommon
+
+        udev # oshi
+
+        vulkan-loader # VulkanMod's lwjgl
+      ]
+      ++ lib.optional textToSpeechSupport flite
+      ++ lib.optional gamemodeSupport gamemode.lib
+      ++ lib.optional controllerSupport libusb1
+      ++ additionalLibs;
+
+      runtimePrograms = [
+        pciutils # need lspci
+        xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+        mesa-demos
+      ]
+      ++ additionalPrograms;
+
+    in
+    [
+      "--set"
+      "NIX_LAUNCHER_WRAPPER"
+      "${placeholder "out"}/bin/${pineconemc'.meta.mainProgram}"
+      "--prefix"
+      "PINECONEMC_JAVA_PATHS"
+      ":"
+      (lib.makeSearchPath "bin/java" jdks)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "--set"
+      "LD_LIBRARY_PATH"
+      "${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath runtimePrograms)
+    ];
+
+  meta = {
+    inherit (pineconemc'.meta)
+      description
+      homepage
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
