From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: add darwin support
Date: Wed, 18 Mar 2026 20:18:36 +0000
Message-ID: <501133.patch.f97e096e3f82@nixpkgs.nixlore.dev>
In-Reply-To: <501133@nixpkgs.nixlore.dev>
References: <501133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501133/commits/f97e096e3f82a873082418f3f92f7348ad0657b6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61f5255b2a89a0daf6215fe42f544c3f4f8709db)
---
 pkgs/by-name/su/sunshine/package.nix | 79 +++++++++++++++++++---------
 1 file changed, 54 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 71ba7020c52d..ebe3acc7ba47 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -50,8 +50,10 @@
   udevCheckHook,
   cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
+  apple-sdk_15,
 }:
 let
+  inherit (stdenv.hostPlatform) isDarwin isLinux;
   stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
 in
 stdenv'.mkDerivation (finalAttrs: {
@@ -87,16 +89,23 @@ stdenv'.mkDerivation (finalAttrs: {
     '';
   };
 
-  postPatch = # remove upstream dependency on systemd and udev
+  postPatch = # don't look for npm since we build webui separately
   ''
+    substituteInPlace cmake/targets/common.cmake \
+      --replace-fail 'find_program(NPM npm REQUIRED)' ""
+  ''
+  # use system boost instead of FetchContent.
+  # FETCH_CONTENT_BOOST_USED prevents Simple-Web-Server from re-finding boost
+  + ''
+    substituteInPlace cmake/dependencies/Boost_Sunshine.cmake \
+      --replace-fail 'set(BOOST_VERSION "1.87.0")' 'set(BOOST_VERSION "${boost.version}")'
+    echo 'set(FETCH_CONTENT_BOOST_USED TRUE)' >> cmake/dependencies/Boost_Sunshine.cmake
+  ''
+  # remove upstream dependency on systemd and udev
+  + lib.optionalString isLinux ''
     substituteInPlace cmake/packaging/linux.cmake \
       --replace-fail 'find_package(Systemd)' "" \
       --replace-fail 'find_package(Udev)' ""
-  ''
-  # don't look for npm since we build webui separately
-  + ''
-    substituteInPlace cmake/targets/common.cmake \
-      --replace-fail 'find_program(NPM npm REQUIRED)' ""
 
     substituteInPlace packaging/linux/dev.lizardbyte.app.Sunshine.desktop \
       --subst-var-by PROJECT_NAME 'Sunshine' \
@@ -116,6 +125,8 @@ stdenv'.mkDerivation (finalAttrs: {
     pkg-config
     python3
     makeWrapper
+  ]
+  ++ lib.optionals isLinux [
     wayland-scanner
     # Avoid fighting upstream's usage of vendored ffmpeg libraries
     autoPatchelfHook
@@ -127,6 +138,14 @@ stdenv'.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    boost
+    curl
+    miniupnpc
+    nlohmann_json
+    openssl
+    libopus
+  ]
+  ++ lib.optionals isLinux [
     avahi
     libevdev
     libpulseaudio
@@ -136,16 +155,12 @@ stdenv'.mkDerivation (finalAttrs: {
     xorg.libXrandr
     xorg.libXtst
     xorg.libXi
-    openssl
-    libopus
-    boost
     libdrm
     wayland
     libffi
     libevdev
     libcap
     libdrm
-    curl
     pcre
     pcre2
     libuuid
@@ -164,15 +179,16 @@ stdenv'.mkDerivation (finalAttrs: {
     svt-av1
     libappindicator
     libnotify
-    miniupnpc
-    nlohmann_json
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cudatoolkit
     cudaPackages.cuda_cudart
+  ]
+  ++ lib.optionals isDarwin [
+    apple-sdk_15
   ];
 
-  runtimeDependencies = [
+  runtimeDependencies = lib.optionals isLinux [
     avahi
     libgbm
     xorg.libXrandr
@@ -182,20 +198,28 @@ stdenv'.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-Wno-dev"
-    # upstream tries to use systemd and udev packages to find these directories in FHS; set the paths explicitly instead
-    (lib.cmakeBool "UDEV_FOUND" true)
-    (lib.cmakeBool "SYSTEMD_FOUND" true)
-    (lib.cmakeFeature "UDEV_RULES_INSTALL_DIR" "lib/udev/rules.d")
-    (lib.cmakeFeature "SYSTEMD_USER_UNIT_INSTALL_DIR" "lib/systemd/user")
-    (lib.cmakeFeature "SYSTEMD_MODULES_LOAD_DIR" "lib/modules-load.d")
     (lib.cmakeBool "BOOST_USE_STATIC" false)
     (lib.cmakeBool "BUILD_DOCS" false)
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_NAME" "nixpkgs")
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_WEBSITE" "https://nixos.org")
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_ISSUE_URL" "https://github.com/NixOS/nixpkgs/issues")
   ]
+  # upstream tries to use systemd and udev packages to find these directories in FHS; set the paths explicitly instead
+  ++ lib.optionals isLinux [
+    (lib.cmakeBool "UDEV_FOUND" true)
+    (lib.cmakeBool "SYSTEMD_FOUND" true)
+    (lib.cmakeFeature "UDEV_RULES_INSTALL_DIR" "lib/udev/rules.d")
+    (lib.cmakeFeature "SYSTEMD_USER_UNIT_INSTALL_DIR" "lib/systemd/user")
+    (lib.cmakeFeature "SYSTEMD_MODULES_LOAD_DIR" "lib/modules-load.d")
+  ]
   ++ lib.optionals (!cudaSupport) [
     (lib.cmakeBool "SUNSHINE_ENABLE_CUDA" false)
+  ]
+  ++ lib.optionals isDarwin [
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "23")
+    (lib.cmakeFeature "OPENSSL_ROOT_DIR" "${openssl.dev}")
+    (lib.cmakeFeature "SUNSHINE_ASSETS_DIR" "sunshine/assets")
+    (lib.cmakeBool "SUNSHINE_BUILD_HOMEBREW" true)
   ];
 
   env = {
@@ -223,7 +247,7 @@ stdenv'.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postInstall = ''
+  postInstall = lib.optionalString isLinux ''
     install -Dm644 ../packaging/linux/dev.lizardbyte.app.Sunshine.desktop $out/share/applications/dev.lizardbyte.app.Sunshine.desktop
   '';
 
@@ -233,12 +257,14 @@ stdenv'.mkDerivation (finalAttrs: {
       --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
-  doInstallCheck = true;
+  doInstallCheck = isLinux;
 
-  nativeInstallCheckInputs = [ udevCheckHook ];
+  nativeInstallCheckInputs = lib.optionals isLinux [ udevCheckHook ];
 
   passthru = {
-    tests.sunshine = nixosTests.sunshine;
+    tests = lib.optionalAttrs isLinux {
+      sunshine = nixosTests.sunshine;
+    };
     updateScript = ./updater.sh;
   };
 
@@ -247,7 +273,10 @@ stdenv'.mkDerivation (finalAttrs: {
     homepage = "https://github.com/LizardByte/Sunshine";
     license = lib.licenses.gpl3Only;
     mainProgram = "sunshine";
-    maintainers = with lib.maintainers; [ devusb ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      devusb
+      anish
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
