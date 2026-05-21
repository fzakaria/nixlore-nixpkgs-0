From: "JostBrand" <brandstetterjost@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Thu, 21 May 2026 21:33:47 +0000
Message-ID: <522799.patch.7ed2698c9d2f@nixpkgs.nixlore.dev>
In-Reply-To: <522799@nixpkgs.nixlore.dev>
References: <522799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522799/commits/7ed2698c9d2f7999c4fef9db8bf2630730e08666
X-GitHub-Login: JostBrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunshine/package.nix | 109 +++++++++++++++++----------
 1 file changed, 70 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 49006ab1c7d1..c22f6106542e 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   autoPatchelfHook,
   autoAddDriverRunpath,
   makeWrapper,
@@ -11,6 +12,7 @@
   avahi,
   libevdev,
   libpulseaudio,
+  pipewire,
   libxtst,
   libxrandr,
   libxi,
@@ -46,6 +48,7 @@
   amf-headers,
   svt-av1,
   vulkan-loader,
+  glslang,
   libappindicator,
   libnotify,
   miniupnpc,
@@ -60,16 +63,40 @@
 let
   inherit (stdenv.hostPlatform) isDarwin isLinux;
   stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+
+  version = "2026.516.143833";
+
+  # Prebuilt FFmpeg binaries from build-deps release matching the submodule commit
+  ffmpegDepsTag = "v2026.516.30821";
+  ffmpegBinaries = stdenv.mkDerivation {
+    pname = "sunshine-ffmpeg-binaries";
+    version = ffmpegDepsTag;
+
+    src = fetchurl {
+      url = "https://github.com/LizardByte/build-deps/releases/download/${ffmpegDepsTag}/Linux-x86_64-ffmpeg.tar.gz";
+      hash = "sha256-wyMZ/MKGe+/o/zria006WDeMOpwb/vkCnJlpMhw7xuw=";
+    };
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r . $out/
+      runHook postInstall
+    '';
+  };
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "sunshine";
-  version = "2025.924.154138";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "LizardByte";
     repo = "Sunshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QrPfZqd9pgufohUjxlTpO6V0v7B41UrXHZaESsFjZ48=";
+    hash = "sha256-3yuhOyW1Rqz4ddZ40z2ZzpAReZQFva0SL595XrnFB60=";
     fetchSubmodules = true;
   };
 
@@ -77,64 +104,64 @@ stdenv'.mkDerivation (finalAttrs: {
   ui = buildNpmPackage {
     inherit (finalAttrs) src version;
     pname = "sunshine-ui";
-    npmDepsHash = "sha256-miRw5JGZ8L+CKnoZkCuVW+ptzFV3Dg21zuS9lqNeHro=";
-
-    # use generated package-lock.json as upstream does not provide one
-    postPatch = ''
-      cp ${./package-lock.json} ./package-lock.json
-    '';
+    npmDepsHash = "sha256-YnNnuAdj/S5LGNytqIsmCApIec8DTWKF6VIJ7AXUctU=";
 
     installPhase = ''
       runHook preInstall
-
       mkdir -p "$out"
       cp -a . "$out"/
-
       runHook postInstall
     '';
   };
 
-  postPatch = # don't look for npm since we build webui separately
-  ''
-    substituteInPlace cmake/targets/common.cmake \
-      --replace-fail 'find_program(NPM npm REQUIRED)' ""
-  ''
-  # use system boost instead of FetchContent.
-  # FETCH_CONTENT_BOOST_USED prevents Simple-Web-Server from re-finding boost
-  + ''
-    substituteInPlace cmake/dependencies/Boost_Sunshine.cmake \
-      --replace-fail 'set(BOOST_VERSION "1.87.0")' 'set(BOOST_VERSION "${boost.version}")'
-    echo 'set(FETCH_CONTENT_BOOST_USED TRUE)' >> cmake/dependencies/Boost_Sunshine.cmake
-  ''
-  # remove upstream dependency on systemd and udev
-  + lib.optionalString isLinux ''
-    substituteInPlace cmake/packaging/linux.cmake \
-      --replace-fail 'find_package(Systemd)' "" \
-      --replace-fail 'find_package(Udev)' ""
+  postPatch =
+    # don't look for npm since we build webui separately
+    ''
+      substituteInPlace cmake/targets/common.cmake \
+        --replace-fail 'find_program(NPM npm REQUIRED)' ""
+    ''
+    # use system boost instead of FetchContent.
+    + ''
+      substituteInPlace cmake/dependencies/Boost_Sunshine.cmake \
+        --replace-fail 'set(BOOST_VERSION "1.89.0")' 'set(BOOST_VERSION "${boost.version}")'
+      echo 'set(FETCH_CONTENT_BOOST_USED TRUE)' >> cmake/dependencies/Boost_Sunshine.cmake
+    ''
+    # remove upstream dependency on systemd and udev
+    + lib.optionalString isLinux ''
+      substituteInPlace cmake/packaging/linux.cmake \
+        --replace-fail 'find_package(Systemd)' "" \
+        --replace-fail 'find_package(Udev)' ""
 
-    substituteInPlace packaging/linux/dev.lizardbyte.app.Sunshine.desktop \
-      --subst-var-by PROJECT_NAME 'Sunshine' \
-      --subst-var-by PROJECT_DESCRIPTION 'Self-hosted game stream host for Moonlight' \
-      --subst-var-by SUNSHINE_DESKTOP_ICON 'sunshine' \
-      --subst-var-by CMAKE_INSTALL_FULL_DATAROOTDIR "$out/share" \
-      --replace-fail '/usr/bin/env systemctl start --u sunshine' 'sunshine'
+      substituteInPlace packaging/linux/dev.lizardbyte.app.Sunshine.desktop \
+        --subst-var-by PROJECT_NAME 'Sunshine' \
+        --subst-var-by PROJECT_DESCRIPTION 'Self-hosted game stream host for Moonlight' \
+        --subst-var-by SUNSHINE_DESKTOP_ICON 'sunshine' \
+        --subst-var-by CMAKE_INSTALL_FULL_DATAROOTDIR "$out/share" \
+        --replace-fail '/usr/bin/env systemctl start --u app-@PROJECT_FQDN@' 'sunshine'
 
-    substituteInPlace packaging/linux/sunshine.service.in \
-      --subst-var-by PROJECT_DESCRIPTION 'Self-hosted game stream host for Moonlight' \
-      --subst-var-by SUNSHINE_EXECUTABLE_PATH $out/bin/sunshine \
-      --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
-  '';
+      substituteInPlace packaging/linux/app-dev.lizardbyte.app.Sunshine.service.in \
+        --subst-var-by PROJECT_DESCRIPTION 'Self-hosted game stream host for Moonlight' \
+        --subst-var-by SUNSHINE_SERVICE_START_COMMAND "ExecStart=$out/bin/sunshine" \
+        --subst-var-by SUNSHINE_SERVICE_STOP_COMMAND "" \
+        --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
+    '';
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    python3
+    (python3.withPackages (
+      ps: with ps; [
+        jinja2
+        setuptools
+      ]
+    ))
     makeWrapper
   ]
   ++ lib.optionals isLinux [
     wayland-scanner
     # Avoid fighting upstream's usage of vendored ffmpeg libraries
     autoPatchelfHook
+    glslang
   ]
   ++ lib.optionals cudaSupport [
     autoAddDriverRunpath
@@ -154,6 +181,7 @@ stdenv'.mkDerivation (finalAttrs: {
     avahi
     libevdev
     libpulseaudio
+    pipewire
     libx11
     libxcb
     libxfixes
@@ -182,6 +210,7 @@ stdenv'.mkDerivation (finalAttrs: {
     libgbm
     amf-headers
     svt-av1
+    vulkan-loader
     libappindicator
     libnotify
   ]
@@ -208,6 +237,7 @@ stdenv'.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_NAME" "nixpkgs")
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_WEBSITE" "https://nixos.org")
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_ISSUE_URL" "https://github.com/NixOS/nixpkgs/issues")
+    (lib.cmakeBool "GLAD_SKIP_PIP_INSTALL" true)
   ]
   # upstream tries to use systemd and udev packages to find these directories in FHS; set the paths explicitly instead
   ++ lib.optionals isLinux [
@@ -216,6 +246,7 @@ stdenv'.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "UDEV_RULES_INSTALL_DIR" "lib/udev/rules.d")
     (lib.cmakeFeature "SYSTEMD_USER_UNIT_INSTALL_DIR" "lib/systemd/user")
     (lib.cmakeFeature "SYSTEMD_MODULES_LOAD_DIR" "lib/modules-load.d")
+    (lib.cmakeFeature "FFMPEG_PREPARED_BINARIES" "${ffmpegBinaries}")
   ]
   ++ lib.optionals (!cudaSupport) [
     (lib.cmakeBool "SUNSHINE_ENABLE_CUDA" false)
