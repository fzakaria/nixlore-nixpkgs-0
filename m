From: "Mehmet Samet Duman" <yongdohyun@projecttick.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] meshmc: init at 7.0.1
Date: Mon, 13 Apr 2026 16:29:50 +0000
Message-ID: <509620.patch.4e46e8c45639@nixpkgs.nixlore.dev>
In-Reply-To: <509620@nixpkgs.nixlore.dev>
References: <509620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620/commits/4e46e8c45639bdbfac90978858d554f10d888ce3
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshmc-unwrapped/package.nix | 116 ++++++++++++++++
 pkgs/by-name/me/meshmc/package.nix           | 132 +++++++++++++++++++
 2 files changed, 248 insertions(+)
 create mode 100644 pkgs/by-name/me/meshmc-unwrapped/package.nix
 create mode 100644 pkgs/by-name/me/meshmc/package.nix

diff --git a/pkgs/by-name/me/meshmc-unwrapped/package.nix b/pkgs/by-name/me/meshmc-unwrapped/package.nix
new file mode 100644
index 000000000000..ddeaea98751b
--- /dev/null
+++ b/pkgs/by-name/me/meshmc-unwrapped/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  cmark,
+  extra-cmake-modules,
+  jdk17,
+  kdePackages,
+  libarchive,
+  ninja,
+  nix-update-script,
+  stripJavaArchivesHook,
+  vulkan-headers,
+  zlib,
+  msaClientID ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "meshmc-unwrapped";
+  version = "7.0.1";
+  snapshottag = "v202604131638";
+
+  src = fetchurl {
+    url = "https://github.com/Project-Tick/Project-Tick/releases/download/${finalAttrs.snapshottag}/meshmc-${finalAttrs.snapshottag}.tar.gz";
+    hash = "sha256-YSrU0dx0ILMcKKP71pPfCUB0Z8IefIgEX21lb7sH6kw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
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
+    kdePackages.qtbase
+    kdePackages.qtnetworkauth
+    libarchive
+    vulkan-headers
+    zlib
+  ];
+
+  postInstall = ''
+    rm -f $out/bin/meshmc-updater
+  '';
+
+  cmakeFlags = [
+    # downstream branding
+    (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nixpkgs")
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
+    description = "Free, open source launcher for Minecraft";
+    longDescription = ''
+      Allows you to have multiple, separate instances of Minecraft (each with
+      their own mods, texture packs, saves, etc) and helps you manage them and
+      their associated options with a simple interface. (Fork of MultiMC, not
+      prism or PolyMC)
+    '';
+    homepage = "https://projecttick.org/p/meshmc";
+    changelog = "https://projecttick.org/product/meshmc/news/release-${finalAttrs.version}";
+    license = with lib.licenses; [
+      # MeshMC License
+      gpl3Plus
+      # Original MultiMC license
+      asl20
+      # Some Prism Launcher and MeshMC assets
+      cc-by-sa-40
+      # LibNBT++, Oxygen Icons
+      lgpl3Plus
+      # rainbow
+      lgpl2Plus
+      # qdcss
+      lgpl3Only
+      # Material Design Icons
+      ofl
+      # lionshead
+      mit
+      # LocalPeer
+      bsd3
+      # Batch Icons
+      batchLicense
+      # murmur2
+      publicDomain
+    ];
+    maintainers = with lib.maintainers; [
+      yongdohyun
+    ];
+    mainProgram = "meshmc";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/me/meshmc/package.nix b/pkgs/by-name/me/meshmc/package.nix
new file mode 100644
index 000000000000..f04eccbc5d45
--- /dev/null
+++ b/pkgs/by-name/me/meshmc/package.nix
@@ -0,0 +1,132 @@
+{
+  addDriverRunpath,
+  alsa-lib,
+  flite,
+  glfw3-minecraft,
+  jdk17,
+  jdk21,
+  jdk25,
+  jdk8,
+  kdePackages,
+  lib,
+  libGL,
+  libx11,
+  libxcursor,
+  libxext,
+  libxrandr,
+  libxxf86vm,
+  libjack2,
+  libpulseaudio,
+  libusb1,
+  openal,
+  pciutils,
+  pipewire,
+  meshmc-unwrapped,
+  stdenv,
+  symlinkJoin,
+  udev,
+  vulkan-loader,
+  xrandr,
+
+  additionalLibs ? [ ],
+  additionalPrograms ? [ ],
+  controllerSupport ? stdenv.hostPlatform.isLinux,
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
+  meshmc' = meshmc-unwrapped.override { inherit msaClientID; };
+in
+
+symlinkJoin {
+  pname = "meshmc";
+  inherit (meshmc') version;
+
+  paths = [ meshmc' ];
+
+  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtimageformats
+    kdePackages.qtsvg
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux kdePackages.qtwayland;
+
+  postBuild = ''
+    wrapQtAppsHook
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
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
+        libxrandr
+        libxxf86vm
+
+        udev # oshi
+
+        vulkan-loader # VulkanMod's lwjgl
+      ]
+      ++ lib.optional textToSpeechSupport flite
+      ++ lib.optional controllerSupport libusb1
+      ++ additionalLibs;
+
+      runtimePrograms = [
+        pciutils # need lspci
+        xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+      ]
+      ++ additionalPrograms;
+
+    in
+    lib.optionals stdenv.hostPlatform.isLinux [
+      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
+      "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
+    ];
+
+  meta = {
+    inherit (meshmc'.meta)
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
