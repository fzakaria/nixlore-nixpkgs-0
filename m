From: "Andre Borge" <andreborge1008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freesmlauncher: typo and format issues
Date: Sun, 03 May 2026 21:50:53 +0000
Message-ID: <516248.patch.eac3e2305e6d@nixpkgs.nixlore.dev>
In-Reply-To: <516248@nixpkgs.nixlore.dev>
References: <516248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516248/commits/eac3e2305e6d425ab35577067ec8b08fa119b68e
X-GitHub-Login: Andre-Borge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fr/freesmlauncher-backup/package.nix      | 135 ++++++++++++++++++
 .../package.nix                               | 107 ++++++++++++++
 2 files changed, 242 insertions(+)
 create mode 100644 pkgs/by-name/fr/freesmlauncher-backup/package.nix
 create mode 100644 pkgs/by-name/fr/freesmlauncher-unwrapped-backup/package.nix

diff --git a/pkgs/by-name/fr/freesmlauncher-backup/package.nix b/pkgs/by-name/fr/freesmlauncher-backup/package.nix
new file mode 100644
index 000000000000..e416a73ec955
--- /dev/null
+++ b/pkgs/by-name/fr/freesmlauncher-backup/package.nix
@@ -0,0 +1,135 @@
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
+  libx11,
+  libXcursor,
+  libXext,
+  libXrandr,
+  libXxf86vm,
+  libjack2,
+  libpulseaudio,
+  libusb1,
+  mesa-demos,
+  openal,
+  pciutils,
+  pipewire,
+  freesmlauncher-unwrapped,
+  clangStdenv,
+  stdenv ? clangStdenv,
+  symlinkJoin,
+  udev,
+  vulkan-loader,
+  xrandr,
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
+assert lib.assertMsg (
+  textToSpeechSupport -> stdenv.hostPlatform.isLinux
+) "textToSpeechSupport only has an effect on Linux.";
+let
+  freesmlauncher' = freesmlauncher-unwrapped.override { inherit msaClientID gamemodeSupport; };
+in
+symlinkJoin {
+  pname = "freesmlauncher";
+  inherit (freesmlauncher') version;
+
+  paths = [ freesmlauncher' ];
+
+  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtsvg
+  ]
+  ++ lib.optional (
+    lib.versionAtLeast kdePackages.qtbase.version "6" && stdenv.hostPlatform.isLinux
+  ) kdePackages.qtwayland;
+  # __structuredAttrs seems to break when using symlinkJoin
+  #__structuredAttrs = true;
+  strictDeps = true;
+  postBuild = ''
+    wrapQtAppsHook
+  '';
+
+  qtWrapperArgs =
+    let
+      runtimeLibs = [
+        stdenv.cc.cc.lib
+        # native versions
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
+        libXcursor
+        libXext
+        libXrandr
+        libXxf86vm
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
+        mesa-demos
+        pciutils # need lspci
+        xrandr # needed for LWJGL [2.9.2, 3)
+      ]
+      ++ additionalPrograms;
+
+    in
+    [ "--prefix PRISMLAUNCHER_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}" ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
+      "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
+    ];
+
+  meta = {
+    inherit (freesmlauncher'.meta)
+      description
+      longDescription
+      homepage
+      changelog
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
diff --git a/pkgs/by-name/fr/freesmlauncher-unwrapped-backup/package.nix b/pkgs/by-name/fr/freesmlauncher-unwrapped-backup/package.nix
new file mode 100644
index 000000000000..d87079285d49
--- /dev/null
+++ b/pkgs/by-name/fr/freesmlauncher-unwrapped-backup/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  zlib,
+  fetchFromGitHub,
+  stdenv ? clangStdenv,
+  darwin,
+  kdePackages,
+  tomlplusplus,
+  ghc_filesystem,
+  stripJavaArchivesHook,
+  cmake,
+  ninja,
+  jdk17,
+  cmark,
+  qrencode,
+  clangStdenv,
+  gamemode,
+  libarchive,
+  extra-cmake-modules,
+  msaClientID ? null,
+  gamemodeSupport ? stdenv.hostPlatform.isLinux,
+}:
+assert lib.assertMsg (
+  gamemodeSupport -> stdenv.hostPlatform.isLinux
+) "gamemodeSupport is only available on Linux.";
+
+let
+  libnbtplusplus = fetchFromGitHub {
+    owner = "PrismLauncher";
+    repo = "libnbtplusplus";
+    rev = "3538933614059f0f44388a2b16f3db25ce42285b";
+    hash = "sha256-6/8clF2yNhfonV16cfIkxVIzuB9i9ThxoLMxAo/fDuY=";
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freesmlauncher-unwrapped";
+  version = "2.2.0";
+  src = fetchFromGitHub {
+    owner = "FreesmTeam";
+    repo = "FreesmLauncher";
+    tag = finalAttrs.version;
+    hash = "sha256-eBr7koLRQHqljzKXHIfwgHXTtbQ7M6UadDVFql5H8gk=";
+  };
+
+  postUnpack = ''
+    rm -rf source/libraries/libnbtplusplus
+    ln -s ${libnbtplusplus} source/libraries/libnbtplusplus
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    extra-cmake-modules
+    jdk17
+    stripJavaArchivesHook
+  ];
+
+  buildInputs = [
+    cmark
+    ghc_filesystem
+    kdePackages.qtbase
+    kdePackages.qtnetworkauth
+    kdePackages.quazip
+    libarchive
+    tomlplusplus
+    qrencode
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.Cocoa
+  ]
+  ++ lib.optional gamemodeSupport gamemode;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nixpkgs")
+  ]
+  ++ lib.optionals (msaClientID != null) [
+    (lib.cmakeFeature "Launcher_MSA_CLIENT_ID" (toString msaClientID))
+  ]
+  ++ lib.optionals (lib.versionOlder kdePackages.qtbase.version "6") [
+    (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" "5")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "INSTALL_BUNDLE" "nodeps")
+    (lib.cmakeFeature "MACOSX_SPARKLE_UPDATE_FEED_URL" "''")
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/Applications/")
+  ];
+
+  doCheck = true;
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "Prism Launcher fork aimed to provide a free way to play Minecraft";
+    homepage = "https://freesmlauncher.org/";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "freesmlauncher";
+    license = lib.licenses.gpl3Only;
+    longDescription = ''
+      Freesm Launcher is a custom launcher for Minecraft that allows you
+      to easily manage multiple installations of Minecraft at once and login
+      with offline account without any restrictions.
+    '';
+    maintainers = with lib.maintainers; [ andreborge ];
+  };
+})
