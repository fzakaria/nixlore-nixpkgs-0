From: "YongDo-Hyun" <froster12@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] projtlauncher: init at 0.0.3
Date: Mon, 08 Dec 2025 20:01:31 +0000
Message-ID: <469082.patch.84fa7cc661b8@nixpkgs.nixlore.dev>
In-Reply-To: <469082@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082/commits/84fa7cc661b86fb8dc30af7cba35a261ce9fb31d
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: YongDo-Hyun <froster12@naver.com>
---
 .../pr/projtlauncher-unwrapped/package.nix    |  22 +--
 pkgs/by-name/pr/projtlauncher/package.nix     | 132 ++++++++++++++++++
 2 files changed, 146 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/pr/projtlauncher/package.nix

diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
index 97a7ba51f29f..7f8d4e5a1af1 100644
--- a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
@@ -6,10 +6,10 @@
   cmark,
   extra-cmake-modules,
   fetchpatch2,
+  qt6Packages,
   gamemode,
   ghc_filesystem,
   jdk17,
-  kdePackages,
   ninja,
   nix-update-script,
   stripJavaArchivesHook,
@@ -24,29 +24,31 @@ assert lib.assertMsg (
 ) "gamemodeSupport is only available on Linux.";
 stdenv.mkDerivation (finalAttrs: {
   pname = "projtlauncher";
-  version = "0.0.3";
+  version = "0.0.3-3";
 
   src = fetchFromGitHub {
     owner = "Project-Tick";
     repo = "ProjT-Launcher";
     tag = finalAttrs.version;
-    hash = "sha256-+josMV3s6g63tLqGNbrBrbrl6Y36+uRmpiVMtbi57Ug=";
+    hash = "sha256-KNZkG4uy0dEOSisT5XmLV49th3Q1Uo2vcWJi2UHaYJI=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     cmake
     ninja
-    extra-cmake-modules
     jdk17
     stripJavaArchivesHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    extra-cmake-modules
   ];
 
   buildInputs = [
     cmark
-    kdePackages.qtbase
-    kdePackages.qtnetworkauth
-    kdePackages.quazip
+    qt6Packages.qtbase
+    qt6Packages.qtnetworkauth
+    qt6Packages.quazip
     tomlplusplus
     zlib
   ]
@@ -71,8 +73,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
-    description = "ProjT Launcher an free, open-source Minecraft launcher.";
+    description = "A free and open-source Minecraft launcher";
     longDescription = ''
       This application lets you create and manage multiple
       independent Minecraft instances, each with its own
diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
new file mode 100644
index 000000000000..d597a275f4ad
--- /dev/null
+++ b/pkgs/by-name/pr/projtlauncher/package.nix
@@ -0,0 +1,132 @@
+{
+  addDriverRunpath,
+  alsa-lib,
+  flite,
+  gamemode,
+  glfw3-minecraft,
+  jdk17,
+  jdk21,
+  jdk8,
+  qt6Packages,
+  lib,
+  libGL,
+  libX11,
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
+  projtlauncher-unwrapped,
+  stdenv,
+  symlinkJoin,
+  udev,
+  vulkan-loader,
+  xrandr,
+
+  additionalLibs ? [ ],
+  additionalPrograms ? [ ],
+  controllerSupport ? stdenv.hostPlatform.isLinux,
+  gamemodeSupport ? stdenv.hostPlatform.isLinux,
+  jdks ? [
+    jdk21 # need for newest Minecraft versions
+    jdk17 # need for old and new Minecraft versions
+    jdk8 # need for legacy Minecraft versions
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
+  projtlauncher' = projtlauncher-unwrapped.override { inherit msaClientID gamemodeSupport; };
+in
+
+symlinkJoin {
+  pname = "projtlauncher";
+  inherit (projtlauncher') version;
+
+  paths = [ projtlauncher' ];
+
+  nativeBuildInputs = [ qt6Packages.wrapQtAppsHook ];
+
+  buildInputs = [
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux qt6Packages.qtwayland;
+
+  postBuild = ''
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
+        libX11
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
+        xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+      ]
+      ++ additionalPrograms;
+
+    in
+    [ "--prefix PROJTLAUNCHER_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}" ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
+      "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
+    ];
+
+  meta = {
+    inherit (projtlauncher'.meta)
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
