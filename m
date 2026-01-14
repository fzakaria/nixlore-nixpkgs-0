From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/37] libopenshot-audio: migrate to by-name
Date: Wed, 14 Jan 2026 23:21:21 +0000
Message-ID: <480196.patch.b79b8c660edf@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/b79b8c660edf2200f24d028adda6437711672d5f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenshot-audio/package.nix | 73 +++++++++++++++++++
 .../libraries/libopenshot-audio/default.nix   | 72 ------------------
 pkgs/top-level/qt5-packages.nix               |  2 -
 3 files changed, 73 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/li/libopenshot-audio/package.nix
 delete mode 100644 pkgs/development/libraries/libopenshot-audio/default.nix

diff --git a/pkgs/by-name/li/libopenshot-audio/package.nix b/pkgs/by-name/li/libopenshot-audio/package.nix
new file mode 100644
index 000000000000..7288bf804841
--- /dev/null
+++ b/pkgs/by-name/li/libopenshot-audio/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  cmake,
+  doxygen,
+  libx11,
+  libxcursor,
+  libxext,
+  libxft,
+  libxinerama,
+  libxrandr,
+  pkg-config,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libopenshot-audio";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenShot";
+    repo = "libopenshot-audio";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-NfwjyX+9OiS4NoB4ubscNF52kF4i3GAVjb4Z/RwkaCI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    pkg-config
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ]
+    ++ (
+      if stdenv.hostPlatform.isDarwin then
+        [
+          zlib
+        ]
+      else
+        [
+          libx11
+          libxcursor
+          libxext
+          libxft
+          libxinerama
+          libxrandr
+        ]
+    );
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  doCheck = true;
+
+  meta = {
+    homepage = "http://openshot.org/";
+    description = "High-quality sound editing library";
+    mainProgram = "openshot-audio-demo";
+    longDescription = ''
+      OpenShot Audio Library (libopenshot-audio) is a program that allows the
+      high-quality editing and playback of audio, and is based on the amazing
+      JUCE library.
+    '';
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
deleted file mode 100644
index b1d41c673c56..000000000000
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  alsa-lib,
-  cmake,
-  doxygen,
-  libx11,
-  libxcursor,
-  libxext,
-  libxft,
-  libxinerama,
-  libxrandr,
-  pkg-config,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libopenshot-audio";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenShot";
-    repo = "libopenshot-audio";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-NfwjyX+9OiS4NoB4ubscNF52kF4i3GAVjb4Z/RwkaCI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    pkg-config
-  ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-    ]
-    ++ (
-      if stdenv.hostPlatform.isDarwin then
-        [
-          zlib
-        ]
-      else
-        [
-          libx11
-          libxcursor
-          libxext
-          libxft
-          libxinerama
-          libxrandr
-        ]
-    );
-
-  strictDeps = true;
-
-  doCheck = true;
-
-  meta = {
-    homepage = "http://openshot.org/";
-    description = "High-quality sound editing library";
-    mainProgram = "openshot-audio-demo";
-    longDescription = ''
-      OpenShot Audio Library (libopenshot-audio) is a program that allows the
-      high-quality editing and playback of audio, and is based on the amazing
-      JUCE library.
-    '';
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 0daf7f661e54..0cd7dcd2efcd 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -110,8 +110,6 @@ makeScopeWithSplicing' {
 
         libopenshot = callPackage ../development/libraries/libopenshot { };
 
-        libopenshot-audio = callPackage ../development/libraries/libopenshot-audio { };
-
         libqglviewer = callPackage ../development/libraries/libqglviewer { };
 
         libqofono = callPackage ../development/libraries/libqofono { };
