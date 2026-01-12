From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/32] rtaudio: move to pkgs/by-name and rename to rtaudio_5
Date: Mon, 12 Jan 2026 16:31:21 +0000
Message-ID: <479415.patch.9c5997eddc5d@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/9c5997eddc5de46d55924d46367b2aa9fb7ca76d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/rt/rtaudio_5/package.nix         | 53 +++++++++++++++++++
 .../libraries/audio/rtaudio/default.nix       | 53 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/rt/rtaudio_5/package.nix
 delete mode 100644 pkgs/development/libraries/audio/rtaudio/default.nix

diff --git a/pkgs/by-name/rt/rtaudio_5/package.nix b/pkgs/by-name/rt/rtaudio_5/package.nix
new file mode 100644
index 000000000000..dd142e55f2d1
--- /dev/null
+++ b/pkgs/by-name/rt/rtaudio_5/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  config,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  alsa-lib,
+  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  libpulseaudio,
+  jackSupport ? true,
+  libjack2,
+  coreaudioSupport ? stdenv.hostPlatform.isDarwin,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rtaudio";
+  version = "5.2.0";
+
+  # nixpkgs-update: no auto update
+  src = fetchFromGitHub {
+    owner = "thestk";
+    repo = "rtaudio";
+    rev = version;
+    sha256 = "0xvahlfj3ysgsjsp53q81hayzw7f99n1g214gh7dwdr52kv2l987";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs =
+    lib.optional alsaSupport alsa-lib
+    ++ lib.optional pulseaudioSupport libpulseaudio
+    ++ lib.optional jackSupport libjack2;
+
+  cmakeFlags = [
+    "-DRTAUDIO_API_ALSA=${if alsaSupport then "ON" else "OFF"}"
+    "-DRTAUDIO_API_PULSE=${if pulseaudioSupport then "ON" else "OFF"}"
+    "-DRTAUDIO_API_JACK=${if jackSupport then "ON" else "OFF"}"
+    "-DRTAUDIO_API_CORE=${if coreaudioSupport then "ON" else "OFF"}"
+  ];
+
+  meta = {
+    description = "Set of C++ classes that provide a cross platform API for realtime audio input/output";
+    homepage = "https://www.music.mcgill.ca/~gary/rtaudio/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/audio/rtaudio/default.nix b/pkgs/development/libraries/audio/rtaudio/default.nix
deleted file mode 100644
index 843788a86357..000000000000
--- a/pkgs/development/libraries/audio/rtaudio/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  config,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  alsa-lib,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
-  libpulseaudio,
-  jackSupport ? true,
-  jack,
-  coreaudioSupport ? stdenv.hostPlatform.isDarwin,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rtaudio";
-  version = "5.2.0";
-
-  # nixpkgs-update: no auto update
-  src = fetchFromGitHub {
-    owner = "thestk";
-    repo = "rtaudio";
-    rev = version;
-    sha256 = "0xvahlfj3ysgsjsp53q81hayzw7f99n1g214gh7dwdr52kv2l987";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs =
-    lib.optional alsaSupport alsa-lib
-    ++ lib.optional pulseaudioSupport libpulseaudio
-    ++ lib.optional jackSupport jack;
-
-  cmakeFlags = [
-    "-DRTAUDIO_API_ALSA=${if alsaSupport then "ON" else "OFF"}"
-    "-DRTAUDIO_API_PULSE=${if pulseaudioSupport then "ON" else "OFF"}"
-    "-DRTAUDIO_API_JACK=${if jackSupport then "ON" else "OFF"}"
-    "-DRTAUDIO_API_CORE=${if coreaudioSupport then "ON" else "OFF"}"
-  ];
-
-  meta = {
-    description = "Set of C++ classes that provide a cross platform API for realtime audio input/output";
-    homepage = "https://www.music.mcgill.ca/~gary/rtaudio/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ magnetophon ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8950f965911..e17a5507401e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3597,9 +3597,7 @@ with pkgs;
 
   rocket = libsForQt5.callPackage ../tools/graphics/rocket { };
 
-  rtaudio = callPackage ../development/libraries/audio/rtaudio {
-    jack = libjack2;
-  };
+  rtaudio = rtaudio_5;
 
   rtmidi = callPackage ../development/libraries/audio/rtmidi {
     jack = libjack2;
