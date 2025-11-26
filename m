From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jellyfin-media-player: 1.12.0 -> ???
Date: Wed, 26 Nov 2025 19:34:55 +0000
Message-ID: <465340.patch.16539b25f1e4@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340/commits/16539b25f1e43e0f3677e15d60803b4abd6dd65f
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP, waiting for upstream to cut a new release.

Creating this patch early on to benefit from the newly acquired
upstream qt6 support.

I got rid of the web patch. It seems to be outdated.

TODO: review all the libs this derivation is depending on. I have the
feeling we probably can get of some.
---
 .../video/jellyfin-media-player/default.nix   | 49 ++++++++++---------
 .../jellyfin-media-player/fix-web-path.patch  | 38 --------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 27 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/video/jellyfin-media-player/fix-web-path.patch

diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
index 15c9748675d6..cdc07ddf0b09 100644
--- a/pkgs/applications/video/jellyfin-media-player/default.nix
+++ b/pkgs/applications/video/jellyfin-media-player/default.nix
@@ -1,63 +1,68 @@
 {
   lib,
-  fetchFromGitHub,
-  fetchpatch,
-  mkDerivation,
-  stdenv,
+
   SDL2,
   cmake,
+  fetchFromGitHub,
+  fribidi,
+  kdePackages,
   libGL,
   libX11,
   libXrandr,
+  libass,
+  libsysprof-capture,
+  libunwind,
   libvdpau,
   mpv,
   ninja,
   pkg-config,
   python3,
   qtbase,
+  qtdeclarative,
+  qttools,
   qtwayland,
   qtwebchannel,
   qtwebengine,
-  qtx11extras,
-  jellyfin-web,
+  stdenv,
   withDbus ? stdenv.hostPlatform.isLinux,
+  wrapQtAppsHook,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "jellyfin-media-player";
-  version = "1.12.0";
+  version = "6c7a37d5e61da281e4cc4b1d51892f785e9566ad";
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-media-player";
-    rev = "v${version}";
-    sha256 = "sha256-IXinyenadnW+a+anQ9e61h+N8vG2r77JPboHm5dN4Iw=";
+    rev = "${version}";
+    sha256 = "sha256-AHYeLxlv+YH1sD6QebEn3qLu//aFeG8wqdQ35W6oZ1s=";
   };
 
   patches = [
     # fix the location of the jellyfin-web path
-    ./fix-web-path.patch
+    #./fix-web-path.patch
     # disable update notifications since the end user can't simply download the release artifacts to update
     ./disable-update-notifications.patch
-
-    # cmake 4 compatibility
-    (fetchpatch {
-      url = "https://github.com/jellyfin/jellyfin-media-player/commit/6c5c603a1db489872832ed560581d98fdee89d6f.patch";
-      hash = "sha256-Blq7y7kOygbZ6uKxPJl9aDXJWqhE0jnM5GNEAwyQEA0=";
-    })
   ];
 
   buildInputs = [
     SDL2
+    libass
     libGL
     libX11
     libXrandr
     libvdpau
     mpv
+    kdePackages.mpvqt
     qtbase
+    qttools
+    qtdeclarative
     qtwebchannel
     qtwebengine
-    qtx11extras
+    libsysprof-capture
+    libunwind
+    fribidi
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     qtwayland
@@ -68,21 +73,19 @@ mkDerivation rec {
     ninja
     pkg-config
     python3
+    wrapQtAppsHook
   ];
 
   cmakeFlags = [
     "-DQTROOT=${qtbase}"
     "-GNinja"
+    "-DUSE_STATIC_MPVQT=OFF"
+    "-DQt6_DIR=${qtbase}/lib/cmake/Qt6"
   ]
   ++ lib.optionals (!withDbus) [
     "-DLINUX_X11POWER=ON"
   ];
 
-  preConfigure = ''
-    # link the jellyfin-web files to be copied by cmake (see fix-web-path.patch)
-    ln -s ${jellyfin-web}/share/jellyfin-web .
-  '';
-
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/bin $out/Applications
     mv "$out/Jellyfin Media Player.app" $out/Applications
diff --git a/pkgs/applications/video/jellyfin-media-player/fix-web-path.patch b/pkgs/applications/video/jellyfin-media-player/fix-web-path.patch
deleted file mode 100644
index 3f182fd407ef..000000000000
--- a/pkgs/applications/video/jellyfin-media-player/fix-web-path.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 9df49da..be1c479 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -106,7 +106,8 @@ endif()
- set(RESOURCE_ROOT .)
- if(APPLE)
-   set(RESOURCE_ROOT Resources)
--  add_resources(TARGET ${MAIN_TARGET} SOURCES ${CMAKE_SOURCE_DIR}/native/ DEST ${RESOURCE_ROOT}/web-client/extension)
-+  install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/../../jellyfin-web/ DESTINATION ${RESOURCE_ROOT}/web-client/desktop)
-+  install(DIRECTORY ${CMAKE_SOURCE_DIR}/native/ DESTINATION ${RESOURCE_ROOT}/web-client/extension)
- endif()
- 
- if(NOT APPLE)
-@@ -119,6 +120,7 @@ if(NOT APPLE)
-       install(FILES ${loc}/qtwebengine_devtools_resources.pak DESTINATION resources)
-     endif()
-   endforeach()
-+  install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/../../jellyfin-web/ DESTINATION ${INSTALL_RESOURCE_DIR}/web-client/desktop)
-   install(DIRECTORY ${CMAKE_SOURCE_DIR}/native/ DESTINATION ${INSTALL_RESOURCE_DIR}/web-client/extension)
- endif()
- 
-diff --git a/src/settings/SettingsComponent.cpp b/src/settings/SettingsComponent.cpp
-index c398523..7023948 100644
---- a/src/settings/SettingsComponent.cpp
-+++ b/src/settings/SettingsComponent.cpp
-@@ -748,7 +748,7 @@ QString SettingsComponent::getWebClientUrl(bool desktop)
- 
-   if (url == "bundled")
-   {
--    auto path = Paths::webExtensionPath() + "find-webclient.html";
-+    auto path = Paths::webClientPath("desktop");
- 
-     url = "file:///" + path;
-   }
--- 
-2.36.0
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e02432868da5..c0f8432f3db0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2072,7 +2072,7 @@ with pkgs;
 
   intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
 
-  jellyfin-media-player = libsForQt5.callPackage ../applications/video/jellyfin-media-player { };
+  jellyfin-media-player = qt6Packages.callPackage ../applications/video/jellyfin-media-player { };
 
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
 
