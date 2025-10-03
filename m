From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sdr-j-fm: migrate to by-name
Date: Fri, 03 Oct 2025 19:46:47 +0000
Message-ID: <448315.patch.1349ad7e63fc@nixpkgs.nixlore.dev>
In-Reply-To: <448315@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315/commits/1349ad7e63fc2a9693b0eeea3615e66cd007b973
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdr-j-fm/default.nix | 78 --------------------
 pkgs/by-name/sd/sdr-j-fm/package.nix         | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 77 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/radio/sdr-j-fm/default.nix
 create mode 100644 pkgs/by-name/sd/sdr-j-fm/package.nix

diff --git a/pkgs/applications/radio/sdr-j-fm/default.nix b/pkgs/applications/radio/sdr-j-fm/default.nix
deleted file mode 100644
index b970a59139d4..000000000000
--- a/pkgs/applications/radio/sdr-j-fm/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  wrapQtAppsHook,
-  pkg-config,
-  qtbase,
-  qwt6_1,
-  fftwFloat,
-  libsamplerate,
-  portaudio,
-  libusb1,
-  libsndfile,
-  featuresOverride ? { },
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sdr-j-fm";
-  # The stable release doen't include the commit the came after 3.16 which
-  # added support for cmake options instead of using cmake set() commands. See
-  # also: https://github.com/JvanKatwijk/sdr-j-fm/pull/25
-  version = "3.16-unstable-2023-12-07";
-
-  src = fetchFromGitHub {
-    owner = "JvanKatwijk";
-    repo = "sdr-j-fm";
-    rev = "8e3a67f8fbf72dd6968cbeb2e3d7d513fd107c71";
-    hash = "sha256-l9WqfhDp2V01lhleYZqRpmyL1Ww+tJj10bjkMMlvyA0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    qtbase
-    qwt6_1
-    fftwFloat
-    libsamplerate
-    portaudio
-    libusb1
-    libsndfile
-  ];
-  cmakeFlags = lib.mapAttrsToList lib.cmakeBool finalAttrs.passthru.features;
-
-  passthru = {
-    features = {
-      # All of these features don't require an external dependencies, although it
-      # may be implied - upstraem bundles everything they need in their repo.
-      AIRSPY = true;
-      SDRPLAY = true;
-      SDRPLAY_V3 = true;
-      HACKRF = true;
-      PLUTO = true;
-      # Some more cmake flags are mentioned in upstream's CMakeLists.txt file
-      # but they don't actually make a difference.
-    }
-    // featuresOverride;
-  };
-
-  postInstall = ''
-    # Weird default of upstream
-    mv $out/linux-bin $out/bin
-  '';
-
-  meta = with lib; {
-    description = "SDR based FM radio receiver software";
-    homepage = "https://github.com/JvanKatwijk/sdr-j-fm";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ doronbehar ];
-    # Upstream doesn't find libusb1 on Darwin. Upstream probably doesn't
-    # support it officially.
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
new file mode 100644
index 000000000000..7e9d44689810
--- /dev/null
+++ b/pkgs/by-name/sd/sdr-j-fm/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt5,
+  libsForQt5,
+  fftwFloat,
+  libsamplerate,
+  portaudio,
+  libusb1,
+  libsndfile,
+  featuresOverride ? { },
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdr-j-fm";
+  # The stable release doen't include the commit the came after 3.16 which
+  # added support for cmake options instead of using cmake set() commands. See
+  # also: https://github.com/JvanKatwijk/sdr-j-fm/pull/25
+  version = "3.16-unstable-2023-12-07";
+
+  src = fetchFromGitHub {
+    owner = "JvanKatwijk";
+    repo = "sdr-j-fm";
+    rev = "8e3a67f8fbf72dd6968cbeb2e3d7d513fd107c71";
+    hash = "sha256-l9WqfhDp2V01lhleYZqRpmyL1Ww+tJj10bjkMMlvyA0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    libsForQt5.qwt6_1
+    fftwFloat
+    libsamplerate
+    portaudio
+    libusb1
+    libsndfile
+  ];
+  cmakeFlags = lib.mapAttrsToList lib.cmakeBool finalAttrs.passthru.features;
+
+  passthru = {
+    features = {
+      # All of these features don't require an external dependencies, although it
+      # may be implied - upstraem bundles everything they need in their repo.
+      AIRSPY = true;
+      SDRPLAY = true;
+      SDRPLAY_V3 = true;
+      HACKRF = true;
+      PLUTO = true;
+      # Some more cmake flags are mentioned in upstream's CMakeLists.txt file
+      # but they don't actually make a difference.
+    }
+    // featuresOverride;
+  };
+
+  postInstall = ''
+    # Weird default of upstream
+    mv $out/linux-bin $out/bin
+  '';
+
+  meta = with lib; {
+    description = "SDR based FM radio receiver software";
+    homepage = "https://github.com/JvanKatwijk/sdr-j-fm";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ doronbehar ];
+    # Upstream doesn't find libusb1 on Darwin. Upstream probably doesn't
+    # support it officially.
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cf07ca6e30b..e0a248860b08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8705,8 +8705,6 @@ with pkgs;
   SDL = SDL_compat;
   SDL2 = sdl2-compat;
 
-  sdr-j-fm = libsForQt5.callPackage ../applications/radio/sdr-j-fm { };
-
   sigdigger = libsForQt5.callPackage ../applications/radio/sigdigger { };
 
   sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
