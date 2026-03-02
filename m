From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mumble: 1.5.857 -> 1.6.x
Date: Mon, 02 Mar 2026 20:05:49 +0000
Message-ID: <495932.patch.70d9a3640f73@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932/commits/70d9a3640f732f4c4b4d4f6d15ca55b822faedb6
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/networking/murmur.nix  |  2 +-
 .../networking/mumble/default.nix             | 37 ++++++++++++-------
 2 files changed, 25 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 1bd7da5ecd97..cdc2ef7f078d 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -362,7 +362,7 @@ in
         PIDFile = lib.mkIf forking "/run/murmur/murmurd.pid";
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         ExecStartPre = "${pkgs.envsubst}/bin/envsubst -i '${configFile}' -o /run/murmur/murmurd.ini";
-        ExecStart = "${cfg.package}/bin/mumble-server -ini /run/murmur/murmurd.ini";
+        ExecStart = "${cfg.package}/bin/mumble-server --ini /run/murmur/murmurd.ini";
         Restart = "always";
         LogsDirectory = lib.mkIf cfg.logToFile "murmur";
         LogsDirectoryMode = "0750";
diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index e729c9940496..5f663f082828 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -1,9 +1,10 @@
 {
+  cli11,
   lib,
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  qt5,
+  qt6,
   cmake,
   ninja,
   avahi,
@@ -33,10 +34,12 @@
   libpulseaudio,
   speechdSupport ? false,
   speechd-minimal,
-  microsoft-gsl,
   nlohmann_json,
   xar,
   makeBinaryWrapper,
+  spdlog,
+  utfcpp,
+  serverSqliteSupport ? true,
 }:
 
 let
@@ -54,18 +57,20 @@ let
           ninja
           pkg-config
           python3
-          qt5.wrapQtAppsHook
-          qt5.qttools
+          qt6.wrapQtAppsHook
+          qt6.qttools
           makeBinaryWrapper
         ]
         ++ (overrides.nativeBuildInputs or [ ]);
 
         buildInputs = [
           boost
+          cli11
           poco
           protobuf
-          microsoft-gsl
           nlohmann_json
+          spdlog
+          utfcpp
         ]
         ++ lib.optionals stdenv.hostPlatform.isLinux [ avahi ]
         ++ (overrides.buildInputs or [ ]);
@@ -75,10 +80,12 @@ let
           "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
           "-D BUILD_NUMBER=${lib.versions.patch source.version}"
           "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds
-          "-D bundled-gsl=OFF"
           "-D bundled-json=OFF"
           "-D warnings-as-errors=OFF" # protobuf 34.x `[[nodiscard]]` workaround https://github.com/mumble-voip/mumble/issues/7102
           "-D use-timestamps=OFF"
+          "-D bundled-cli11=OFF"
+          "-D bundled-spdlog=OFF"
+          "-D bundled-utfcpp=OFF"
         ]
         ++ (overrides.cmakeFlags or [ ]);
 
@@ -109,7 +116,7 @@ let
 
       platforms = lib.platforms.darwin;
       nativeBuildInputs = [
-        qt5.qttools
+        qt6.qttools
       ];
 
       buildInputs = [
@@ -119,7 +126,7 @@ let
         libsndfile
         libvorbis
         speexdsp
-        qt5.qtsvg
+        qt6.qtsvg
         rnnoise
       ]
       ++ lib.optional (!jackSupport && alsaSupport) alsa-lib
@@ -134,6 +141,7 @@ let
       cmakeFlags = [
         "-D server=OFF"
         "-D bundled-speex=OFF"
+        "-D bundled-rnnoise=OFF"
         "-D bundle-qt-translations=OFF"
         "-D update=OFF"
         "-D overlay-xcompile=OFF"
@@ -153,8 +161,8 @@ let
       env.NIX_CFLAGS_COMPILE = lib.optionalString speechdSupport "-I${speechd-minimal}/include/speech-dispatcher";
 
       patches = [
-        ./fix-plugin-copy.patch
-        ./fix-plugin-updater-cxx20.patch
+        #  ./fix-plugin-copy.patch
+        #  ./fix-plugin-updater-cxx20.patch
       ];
 
       postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -196,6 +204,9 @@ let
       cmakeFlags = [
         "-D client=OFF"
         (lib.cmakeBool "ice" iceSupport)
+        (lib.cmakeBool "enable-mysql" false)
+        (lib.cmakeBool "enable-postgresql" false)
+        (lib.cmakeBool "enable-sqlite" serverSqliteSupport)
       ]
       ++ lib.optionals iceSupport [
         "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
@@ -219,14 +230,14 @@ let
     } source;
 
   source = rec {
-    version = "1.5.939";
+    version = "1.6.0-alpha2";
 
     # Needs submodules
     src = fetchFromGitHub {
       owner = "mumble-voip";
       repo = "mumble";
-      tag = "v${version}";
-      hash = "sha256-tQZuyEunxYvl6HHLqI2Yu5Vl/NsW2QsNdMP1yP+MOYs=";
+      rev = "v1.6.0-alpha2";
+      hash = "sha256-twAMQs7+IffOkQzUqA5YyM10ePMJMp6AlsBi24w5jQg=";
       fetchSubmodules = true;
     };
   };
