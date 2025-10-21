From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] traverso: move to by-name/
Date: Tue, 21 Oct 2025 00:10:22 +0000
Message-ID: <454032.patch.490bc12f6de3@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/490bc12f6de312c9d27a90e1d4dce1f005337123
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/traverso/default.nix | 70 -------------------
 pkgs/by-name/tr/traverso/package.nix         | 72 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 72 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/audio/traverso/default.nix
 create mode 100644 pkgs/by-name/tr/traverso/package.nix

diff --git a/pkgs/applications/audio/traverso/default.nix b/pkgs/applications/audio/traverso/default.nix
deleted file mode 100644
index d58ccbf940f0..000000000000
--- a/pkgs/applications/audio/traverso/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchurl,
-  cmake,
-  pkg-config,
-  alsa-lib,
-  fftw,
-  flac,
-  lame,
-  libjack2,
-  libmad,
-  libpulseaudio,
-  libsamplerate,
-  libsndfile,
-  libvorbis,
-  portaudio,
-  qtbase,
-  wavpack,
-}:
-mkDerivation {
-  pname = "traverso";
-  version = "0.49.6";
-
-  src = fetchurl {
-    url = "https://traverso-daw.org/traverso-0.49.6.tar.gz";
-    sha256 = "12f7x8kw4fw1j0xkwjrp54cy4cv1ql0zwz2ba5arclk4pf6bhl7q";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    alsa-lib
-    fftw
-    flac.dev
-    libjack2
-    lame
-    libmad
-    libpulseaudio
-    libsamplerate.dev
-    libsndfile.dev
-    libvorbis
-    portaudio
-    qtbase
-    wavpack
-  ];
-
-  cmakeFlags = [
-    "-DWANT_PORTAUDIO=1"
-    "-DWANT_PULSEAUDIO=1"
-    "-DWANT_MP3_ENCODE=1"
-    "-DWANT_LV2=0"
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    description = "Cross-platform multitrack audio recording and audio editing suite";
-    mainProgram = "traverso";
-    homepage = "https://traverso-daw.org/";
-    license = with licenses; [
-      gpl2Plus
-      lgpl21Plus
-    ];
-    platforms = platforms.all;
-    maintainers = with maintainers; [ coconnor ];
-  };
-}
diff --git a/pkgs/by-name/tr/traverso/package.nix b/pkgs/by-name/tr/traverso/package.nix
new file mode 100644
index 000000000000..c554ac5683c9
--- /dev/null
+++ b/pkgs/by-name/tr/traverso/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  fftw,
+  flac,
+  lame,
+  libjack2,
+  libmad,
+  libpulseaudio,
+  libsamplerate,
+  libsndfile,
+  libvorbis,
+  portaudio,
+  wavpack,
+  libsForQt5,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "traverso";
+  version = "0.49.6";
+
+  src = fetchurl {
+    url = "https://traverso-daw.org/traverso-${finalAttrs.version}.tar.gz";
+    sha256 = "12f7x8kw4fw1j0xkwjrp54cy4cv1ql0zwz2ba5arclk4pf6bhl7q";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    fftw
+    flac.dev
+    libjack2
+    lame
+    libmad
+    libpulseaudio
+    libsamplerate.dev
+    libsndfile.dev
+    libvorbis
+    portaudio
+    libsForQt5.qtbase
+    wavpack
+  ];
+
+  cmakeFlags = [
+    "-DWANT_PORTAUDIO=1"
+    "-DWANT_PULSEAUDIO=1"
+    "-DWANT_MP3_ENCODE=1"
+    "-DWANT_LV2=0"
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    description = "Cross-platform multitrack audio recording and audio editing suite";
+    mainProgram = "traverso";
+    homepage = "https://traverso-daw.org/";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl21Plus
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ coconnor ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c68da360a1c..28073e101548 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12634,8 +12634,6 @@ with pkgs;
   transmission_4-qt6 = transmission_4.override { enableQt6 = true; };
   transmission_4-qt = transmission_4-qt5;
 
-  traverso = libsForQt5.callPackage ../applications/audio/traverso { };
-
   tinywl = callPackage ../applications/window-managers/tinywl {
     wlroots = wlroots_0_19;
   };
