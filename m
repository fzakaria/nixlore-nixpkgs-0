From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] libcec{,_platform}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:36 +0000
Message-ID: <480855.patch.6e1f3c18291b@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/6e1f3c18291b973f31fc2c459fee12bff90bccde
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libcec/package.nix            | 53 +++++++++++++++++++
 pkgs/by-name/li/libcec_platform/package.nix   | 48 +++++++++++++++++
 pkgs/development/libraries/libcec/default.nix | 53 -------------------
 .../development/libraries/libcec/platform.nix | 48 -----------------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 101 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/li/libcec/package.nix
 create mode 100644 pkgs/by-name/li/libcec_platform/package.nix
 delete mode 100644 pkgs/development/libraries/libcec/default.nix
 delete mode 100644 pkgs/development/libraries/libcec/platform.nix

diff --git a/pkgs/by-name/li/libcec/package.nix b/pkgs/by-name/li/libcec/package.nix
new file mode 100644
index 000000000000..edaf5eb8dd21
--- /dev/null
+++ b/pkgs/by-name/li/libcec/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  udev,
+  libcec_platform,
+  withLibraspberrypi ? false,
+  libraspberrypi,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcec";
+  version = "7.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Pulse-Eight";
+    repo = "libcec";
+    rev = "libcec-${version}";
+    sha256 = "sha256-t8GUQKWTcxjyaAlsTP4C+heYiVYowG7x+fmjHPND7As=";
+  };
+
+  # Fix dlopen path
+  postPatch = ''
+    substituteInPlace include/cecloader.h --replace "\"libcec." "\"$out/lib/libcec."
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+  buildInputs = [
+    libcec_platform
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux udev
+  ++ lib.optional withLibraspberrypi libraspberrypi;
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=1"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-DHAVE_LINUX_API=1"
+  ];
+
+  meta = {
+    description = "Allows you (with the right hardware) to control your device with your TV remote control using existing HDMI cabling";
+    homepage = "http://libcec.pulse-eight.com";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    teams = [ lib.teams.kodi ];
+  };
+}
diff --git a/pkgs/by-name/li/libcec_platform/package.nix b/pkgs/by-name/li/libcec_platform/package.nix
new file mode 100644
index 000000000000..c98d9ae63234
--- /dev/null
+++ b/pkgs/by-name/li/libcec_platform/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "p8-platform";
+  version = "2.1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Pulse-Eight";
+    repo = "platform";
+    rev = "p8-platform-${version}";
+    hash = "sha256-zAI/AOLJAunv+cCQ6bOXrgkW+wl5frj3ktzx2cDeCCk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  patches = [
+    # required for cmake 4 support
+    (fetchpatch {
+      name = "libcec-platform-fix-cmake4-1.patch";
+      url = "https://github.com/Pulse-Eight/platform/commit/7350df98980b4e7036812b15812e3cb3c9353816.patch";
+      includes = [ "CMakeLists.txt" ];
+      hash = "sha256-YbxQxmXF2Iv67SjX/kMD9Df2nggBFX0fBFMyNdXXZtI=";
+    })
+    # required for cmake 4 support
+    (fetchpatch {
+      name = "libcec-platform-fix-cmake4-5.patch";
+      url = "https://github.com/Pulse-Eight/platform/commit/d7faed1c696b1a6a67f114a63a0f4c085f0f9195.patch";
+      includes = [ "CMakeLists.txt" ];
+      hash = "sha256-T+quL5wxc1w+KyNGxW443Ud+r6FVPej6jN6oXQ5pkRs=";
+    })
+  ];
+
+  cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_CXX_FLAGS='-std=c++11'";
+
+  meta = {
+    description = "Platform library for libcec and Kodi addons";
+    homepage = "https://github.com/Pulse-Eight/platform";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    teams = [ lib.teams.kodi ];
+  };
+}
diff --git a/pkgs/development/libraries/libcec/default.nix b/pkgs/development/libraries/libcec/default.nix
deleted file mode 100644
index edaf5eb8dd21..000000000000
--- a/pkgs/development/libraries/libcec/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  udev,
-  libcec_platform,
-  withLibraspberrypi ? false,
-  libraspberrypi,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libcec";
-  version = "7.1.1";
-
-  src = fetchFromGitHub {
-    owner = "Pulse-Eight";
-    repo = "libcec";
-    rev = "libcec-${version}";
-    sha256 = "sha256-t8GUQKWTcxjyaAlsTP4C+heYiVYowG7x+fmjHPND7As=";
-  };
-
-  # Fix dlopen path
-  postPatch = ''
-    substituteInPlace include/cecloader.h --replace "\"libcec." "\"$out/lib/libcec."
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ];
-  buildInputs = [
-    libcec_platform
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux udev
-  ++ lib.optional withLibraspberrypi libraspberrypi;
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=1"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-DHAVE_LINUX_API=1"
-  ];
-
-  meta = {
-    description = "Allows you (with the right hardware) to control your device with your TV remote control using existing HDMI cabling";
-    homepage = "http://libcec.pulse-eight.com";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    teams = [ lib.teams.kodi ];
-  };
-}
diff --git a/pkgs/development/libraries/libcec/platform.nix b/pkgs/development/libraries/libcec/platform.nix
deleted file mode 100644
index c98d9ae63234..000000000000
--- a/pkgs/development/libraries/libcec/platform.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "p8-platform";
-  version = "2.1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "Pulse-Eight";
-    repo = "platform";
-    rev = "p8-platform-${version}";
-    hash = "sha256-zAI/AOLJAunv+cCQ6bOXrgkW+wl5frj3ktzx2cDeCCk=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  patches = [
-    # required for cmake 4 support
-    (fetchpatch {
-      name = "libcec-platform-fix-cmake4-1.patch";
-      url = "https://github.com/Pulse-Eight/platform/commit/7350df98980b4e7036812b15812e3cb3c9353816.patch";
-      includes = [ "CMakeLists.txt" ];
-      hash = "sha256-YbxQxmXF2Iv67SjX/kMD9Df2nggBFX0fBFMyNdXXZtI=";
-    })
-    # required for cmake 4 support
-    (fetchpatch {
-      name = "libcec-platform-fix-cmake4-5.patch";
-      url = "https://github.com/Pulse-Eight/platform/commit/d7faed1c696b1a6a67f114a63a0f4c085f0f9195.patch";
-      includes = [ "CMakeLists.txt" ];
-      hash = "sha256-T+quL5wxc1w+KyNGxW443Ud+r6FVPej6jN6oXQ5pkRs=";
-    })
-  ];
-
-  cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin "-DCMAKE_CXX_FLAGS='-std=c++11'";
-
-  meta = {
-    description = "Platform library for libcec and Kodi addons";
-    homepage = "https://github.com/Pulse-Eight/platform";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-    teams = [ lib.teams.kodi ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 760f2395b7f0..ace44b4e8901 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7135,10 +7135,6 @@ with pkgs;
     else
       pkgs.libcanberra-gtk2;
 
-  libcec = callPackage ../development/libraries/libcec { };
-
-  libcec_platform = callPackage ../development/libraries/libcec/platform.nix { };
-
   libchamplain_libsoup3 = libchamplain.override { withLibsoup3 = true; };
 
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
