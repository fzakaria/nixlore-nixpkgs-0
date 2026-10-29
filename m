From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gpu-screen-recorder{,-gtk,-ui,-notification}: modernize
Date: Thu, 29 Oct 2026 00:51:18 +0000
Message-ID: <580322.patch.c3a444a7e9c4@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322/commits/c3a444a7e9c42fe867ddd28d198429b88b0a125a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gp/gpu-screen-recorder-gtk/package.nix    | 40 ++++++------
 .../package.nix                               | 26 ++++----
 .../gp/gpu-screen-recorder-ui/package.nix     | 25 ++++---
 .../gp/gpu-screen-recorder/package.nix        | 65 ++++++++++---------
 4 files changed, 78 insertions(+), 78 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
index 009723c9435e..606376bc4789 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
@@ -1,31 +1,34 @@
 {
-  stdenv,
   lib,
-  fetchgit,
-  pkg-config,
+  stdenv,
   addDriverRunpath,
   desktop-file-utils,
-  makeWrapper,
-  meson,
-  ninja,
+  fetchgit,
+  gitUpdater,
+  gpu-screen-recorder,
   gtk3,
   libayatana-appindicator,
-  libpulseaudio,
   libdrm,
-  gpu-screen-recorder,
   libglvnd,
+  libpulseaudio,
   libx11,
   libxrandr,
+  makeWrapper,
+  meson,
+  ninja,
+  pkg-config,
   wayland,
   wrapGAppsHook3,
   wrapperDir ? "/run/wrappers/bin",
-  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-gtk";
   version = "5.8.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-gtk";
     tag = finalAttrs.version;
@@ -33,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    addDriverRunpath
     desktop-file-utils
     pkg-config
     makeWrapper
@@ -40,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     wrapGAppsHook3
   ];
-
   buildInputs = [
     gtk3
     libayatana-appindicator
@@ -51,8 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ];
 
-  __structuredAttrs = true;
-  strictDeps = true;
+  mesonBuildType = "release";
 
   preFixup =
     let
@@ -63,27 +65,25 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       gappsWrapperArgs+=(--prefix PATH : ${wrapperDir})
       gappsWrapperArgs+=(--suffix PATH : ${lib.makeBinPath [ gpu-screen-recorder-wrapped ]})
-      gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libglvnd
-          addDriverRunpath.driverLink
-        ]
-      })
     '';
 
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/.gpu-screen-recorder-gtk-wrapped
+    addDriverRunpath $out/bin/.gpu-screen-recorder-gtk-wrapped
+  '';
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
-    changelog = "https://git.dec05eba.com/gpu-screen-recorder-gtk/tree/com.dec05eba.gpu_screen_recorder.appdata.xml#n82";
     description = "GTK frontend for gpu-screen-recorder";
     homepage = "https://git.dec05eba.com/gpu-screen-recorder-gtk/about/";
     license = lib.licenses.gpl3Only;
-    mainProgram = "gpu-screen-recorder-gtk";
     maintainers = with lib.maintainers; [
       babbaj
       js6pak
       keenanweaver
     ];
     platforms = lib.platforms.linux;
+    mainProgram = "gpu-screen-recorder-gtk";
   };
 })
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
index 9c055bf99ac7..2d54343f2dbd 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
@@ -1,8 +1,9 @@
 {
+  lib,
+  stdenv,
   fetchgit,
   gitUpdater,
   gsettings-desktop-schemas,
-  lib,
   libglvnd,
   libx11,
   libxext,
@@ -14,21 +15,24 @@
   ninja,
   pango,
   pkg-config,
-  stdenv,
-  wayland-scanner,
   wayland,
+  wayland-scanner,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-notification";
   version = "1.3.8";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-notification";
     tag = finalAttrs.version;
     hash = "sha256-nojlYxNqoB9x8LBNYKERzQzp+l+cALkKYV+ORMZjBlo=";
   };
 
+  depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
     meson
     ninja
@@ -36,9 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     wayland-scanner
   ];
-
-  depsBuildBuild = [ pkg-config ];
-
   buildInputs = [
     libglvnd
     pango
@@ -51,15 +52,15 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
   ];
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   mesonBuildType = "release";
 
   postInstall = ''
     wrapProgram "$out/bin/gsr-notify" \
-      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
+      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/.gsr-notify-wrapped
   '';
 
   passthru.updateScript = gitUpdater { };
@@ -68,12 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Notification in the style of ShadowPlay";
     homepage = "https://git.dec05eba.com/gpu-screen-recorder-notification/about";
     license = lib.licenses.gpl3Only;
-    mainProgram = "gsr-notify";
     maintainers = with lib.maintainers; [
       AhmedAmr
       keenanweaver
     ];
     platforms = lib.platforms.linux;
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    mainProgram = "gsr-notify";
   };
 })
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
index 633e08396dc8..f8fefa37abc8 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   dbus,
   desktop-file-utils,
   fetchgit,
@@ -6,7 +8,6 @@
   gpu-screen-recorder,
   gpu-screen-recorder-notification,
   gsettings-desktop-schemas,
-  lib,
   libcap,
   libdrm,
   libglvnd,
@@ -26,9 +27,8 @@
   ninja,
   pango,
   pkg-config,
-  stdenv,
-  wayland-scanner,
   wayland,
+  wayland-scanner,
   wrapperDir ? "/run/wrappers/bin",
 }:
 
@@ -36,12 +36,16 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-ui";
   version = "1.15.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
     tag = finalAttrs.version;
     hash = "sha256-tFP2KsZJxmcyfFt8EKM7Rusl0uNvTGY9EIkklFJfUvA=";
   };
 
+  depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
     meson
     ninja
@@ -50,9 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     desktop-file-utils
     wayland-scanner
   ];
-
-  depsBuildBuild = [ pkg-config ];
-
   buildInputs = [
     libx11
     libxrandr
@@ -74,11 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
   ];
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   mesonBuildType = "release";
-
   mesonFlags = [
     # must be handled in the nixos module as extra file permissions are stripped in the nix store
     (lib.mesonBool "capabilities" false)
@@ -92,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     in
     ''
       wrapProgram "$out/bin/gsr-ui" \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}" \
         --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
         --prefix PATH : "${wrapperDir}" \
         --suffix PATH : "${
@@ -103,18 +99,21 @@ stdenv.mkDerivation (finalAttrs: {
         }"
     '';
 
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/.gsr-ui-wrapped
+  '';
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "Fullscreen overlay UI for GPU Screen Recorder in the style of ShadowPlay";
     homepage = "https://git.dec05eba.com/gpu-screen-recorder-ui/about";
     license = lib.licenses.gpl3Only;
-    mainProgram = "gsr-ui";
     maintainers = with lib.maintainers; [
       AhmedAmr
       keenanweaver
     ];
     platforms = lib.platforms.linux;
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    mainProgram = "gsr-ui";
   };
 })
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 9c29b4130265..37cc564c99a7 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -1,37 +1,40 @@
 {
-  stdenv,
   lib,
-  fetchgit,
-  makeWrapper,
-  meson,
-  ninja,
+  stdenv,
   addDriverRunpath,
-  pkg-config,
-  libxcomposite,
-  libpulseaudio,
   dbus,
+  fetchgit,
   ffmpeg,
-  wayland,
-  wayland-scanner,
-  vulkan-headers,
-  pipewire,
+  gitUpdater,
   libdrm,
-  libva,
   libglvnd,
+  libjpeg_turbo,
+  libpulseaudio,
+  libva,
+  libxcomposite,
   libxdamage,
+  libxfixes,
   libxi,
   libxrandr,
-  libxfixes,
-  libjpeg_turbo,
+  makeWrapper,
+  meson,
+  ninja,
+  pipewire,
+  pkg-config,
   versionCheckHook,
+  vulkan-headers,
+  wayland,
+  wayland-scanner,
   wrapperDir ? "/run/wrappers/bin",
-  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder";
   version = "6.1.6";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder";
     tag = finalAttrs.version;
@@ -43,16 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "libturbojpeg.so.0" "${lib.getLib libjpeg_turbo}/lib/libturbojpeg${stdenv.hostPlatform.extensions.sharedLibrary}"
   '';
 
+  depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
+    addDriverRunpath
     pkg-config
     makeWrapper
     meson
     ninja
     wayland-scanner
   ];
-
-  depsBuildBuild = [ pkg-config ];
-
   buildInputs = [
     libxcomposite
     libpulseaudio
@@ -69,17 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
   ];
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
+  mesonBuildType = "release";
   mesonFlags = [
     # Install the upstream systemd unit
     (lib.mesonBool "systemd" true)
     # Enable Wayland support
     (lib.mesonBool "portal" true)
+    # Record audio from single applications
+    (lib.mesonBool "app_audio" true)
     # Handle by the module
     (lib.mesonBool "capabilities" false)
     (lib.mesonBool "nvidia_suspend_fix" false)
@@ -91,30 +90,32 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir $out/bin/.wrapped
     mv $out/bin/gpu-screen-recorder $out/bin/.wrapped/
     makeWrapper "$out/bin/.wrapped/gpu-screen-recorder" "$out/bin/gpu-screen-recorder" \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          libglvnd
-          addDriverRunpath.driverLink
-        ]
-      }" \
       --prefix PATH : "${wrapperDir}" \
       --suffix PATH : "$out/bin"
     substituteInPlace $out/lib/systemd/user/gpu-screen-recorder.service \
       --replace-fail "ExecStart=gpu-screen-recorder" "ExecStart=$out/bin/gpu-screen-recorder"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/.wrapped/gpu-screen-recorder
+    addDriverRunpath $out/bin/.wrapped/gpu-screen-recorder
+  '';
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "Screen recorder that has minimal impact on system performance by recording a window using the GPU only";
     homepage = "https://git.dec05eba.com/gpu-screen-recorder/about/";
     license = lib.licenses.gpl3Only;
-    mainProgram = "gpu-screen-recorder";
     maintainers = with lib.maintainers; [
       babbaj
       js6pak
       keenanweaver
     ];
     platforms = lib.platforms.linux;
+    mainProgram = "gpu-screen-recorder";
   };
 })
