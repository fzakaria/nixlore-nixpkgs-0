From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hydrogen: migrate to by-name
Date: Fri, 18 Jul 2025 13:33:00 +0000
Message-ID: <426384.patch.3bdf74b5db6b@nixpkgs.nixlore.dev>
In-Reply-To: <426384@nixpkgs.nixlore.dev>
References: <426384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426384/commits/3bdf74b5db6bea11f9d1564f0b0054a4fa291053
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/hydrogen/default.nix | 64 --------------------
 pkgs/by-name/hy/hydrogen/package.nix         | 64 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/audio/hydrogen/default.nix
 create mode 100644 pkgs/by-name/hy/hydrogen/package.nix

diff --git a/pkgs/applications/audio/hydrogen/default.nix b/pkgs/applications/audio/hydrogen/default.nix
deleted file mode 100644
index 6d81b7cc4a6d..000000000000
--- a/pkgs/applications/audio/hydrogen/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  alsa-lib,
-  ladspa-sdk,
-  lash,
-  libarchive,
-  libjack2,
-  liblo,
-  libpulseaudio,
-  libsndfile,
-  lrdf,
-  qtbase,
-  qttools,
-  qtxmlpatterns,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "hydrogen";
-  version = "1.2.4";
-
-  src = fetchFromGitHub {
-    owner = "hydrogen-music";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-OMd8t043JVfMEfRjLdcE/R/4ymGp2yennkCjyX75r8Q=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    alsa-lib
-    ladspa-sdk
-    lash
-    libarchive
-    libjack2
-    liblo
-    libpulseaudio
-    libsndfile
-    lrdf
-    qtbase
-    qttools
-    qtxmlpatterns
-  ];
-
-  cmakeFlags = [
-    "-DWANT_DEBUG=OFF"
-  ];
-
-  meta = with lib; {
-    description = "Advanced drum machine";
-    homepage = "http://www.hydrogen-music.org";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
-  };
-}
diff --git a/pkgs/by-name/hy/hydrogen/package.nix b/pkgs/by-name/hy/hydrogen/package.nix
new file mode 100644
index 000000000000..6d81b7cc4a6d
--- /dev/null
+++ b/pkgs/by-name/hy/hydrogen/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapQtAppsHook,
+  alsa-lib,
+  ladspa-sdk,
+  lash,
+  libarchive,
+  libjack2,
+  liblo,
+  libpulseaudio,
+  libsndfile,
+  lrdf,
+  qtbase,
+  qttools,
+  qtxmlpatterns,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hydrogen";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "hydrogen-music";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-OMd8t043JVfMEfRjLdcE/R/4ymGp2yennkCjyX75r8Q=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+  buildInputs = [
+    alsa-lib
+    ladspa-sdk
+    lash
+    libarchive
+    libjack2
+    liblo
+    libpulseaudio
+    libsndfile
+    lrdf
+    qtbase
+    qttools
+    qtxmlpatterns
+  ];
+
+  cmakeFlags = [
+    "-DWANT_DEBUG=OFF"
+  ];
+
+  meta = with lib; {
+    description = "Advanced drum machine";
+    homepage = "http://www.hydrogen-music.org";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ orivej ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5a5df1edd29..829e198da173 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12518,8 +12518,6 @@ with pkgs;
 
   hushboard = python3.pkgs.callPackage ../applications/audio/hushboard { };
 
-  hydrogen = qt5.callPackage ../applications/audio/hydrogen { };
-
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
 
   jackline = callPackage ../applications/networking/instant-messengers/jackline {
