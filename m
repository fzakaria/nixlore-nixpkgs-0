From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] rtmidi: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:22 +0000
Message-ID: <479415.patch.58ce9cf92459@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/58ce9cf924595dd55a88510c11e66ecb3ab96e87
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/rt/rtmidi/package.nix            | 46 +++++++++++++++++++
 .../libraries/audio/rtmidi/default.nix        | 46 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 46 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/rt/rtmidi/package.nix
 delete mode 100644 pkgs/development/libraries/audio/rtmidi/default.nix

diff --git a/pkgs/by-name/rt/rtmidi/package.nix b/pkgs/by-name/rt/rtmidi/package.nix
new file mode 100644
index 000000000000..774c754447d3
--- /dev/null
+++ b/pkgs/by-name/rt/rtmidi/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  alsa-lib,
+  jackSupport ? true,
+  libjack2,
+  coremidiSupport ? stdenv.hostPlatform.isDarwin,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rtmidi";
+  version = "6.0.0";
+
+  src = fetchFromGitHub {
+    owner = "thestk";
+    repo = "rtmidi";
+    tag = version;
+    hash = "sha256-QuUeFx8rPpe0+exB3chT6dUceDa/7ygVy+cQYykq7e0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = lib.optional alsaSupport alsa-lib ++ lib.optional jackSupport libjack2;
+
+  cmakeFlags = [
+    "-DRTMIDI_API_ALSA=${if alsaSupport then "ON" else "OFF"}"
+    "-DRTMIDI_API_JACK=${if jackSupport then "ON" else "OFF"}"
+    "-DRTMIDI_API_CORE=${if coremidiSupport then "ON" else "OFF"}"
+  ];
+
+  meta = {
+    description = "Set of C++ classes that provide a cross platform API for realtime MIDI input/output";
+    homepage = "https://www.music.mcgill.ca/~gary/rtmidi/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
deleted file mode 100644
index fb8d867d96f8..000000000000
--- a/pkgs/development/libraries/audio/rtmidi/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  alsa-lib,
-  jackSupport ? true,
-  jack,
-  coremidiSupport ? stdenv.hostPlatform.isDarwin,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rtmidi";
-  version = "6.0.0";
-
-  src = fetchFromGitHub {
-    owner = "thestk";
-    repo = "rtmidi";
-    tag = version;
-    hash = "sha256-QuUeFx8rPpe0+exB3chT6dUceDa/7ygVy+cQYykq7e0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = lib.optional alsaSupport alsa-lib ++ lib.optional jackSupport jack;
-
-  cmakeFlags = [
-    "-DRTMIDI_API_ALSA=${if alsaSupport then "ON" else "OFF"}"
-    "-DRTMIDI_API_JACK=${if jackSupport then "ON" else "OFF"}"
-    "-DRTMIDI_API_CORE=${if coremidiSupport then "ON" else "OFF"}"
-  ];
-
-  meta = {
-    description = "Set of C++ classes that provide a cross platform API for realtime MIDI input/output";
-    homepage = "https://www.music.mcgill.ca/~gary/rtmidi/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ magnetophon ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e17a5507401e..5090427f2048 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3599,10 +3599,6 @@ with pkgs;
 
   rtaudio = rtaudio_5;
 
-  rtmidi = callPackage ../development/libraries/audio/rtmidi {
-    jack = libjack2;
-  };
-
   mpi = openmpi; # this attribute should used to build MPI applications
   openmodelica = recurseIntoAttrs (callPackage ../applications/science/misc/openmodelica { });
 
