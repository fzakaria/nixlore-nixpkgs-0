From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pianobooster: migrate to by-name
Date: Thu, 24 Jul 2025 13:53:49 +0000
Message-ID: <428058.patch.34522e9fa5b5@nixpkgs.nixlore.dev>
In-Reply-To: <428058@nixpkgs.nixlore.dev>
References: <428058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428058/commits/34522e9fa5b59bbc96951be8a5b3b62880cd303c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pianobooster/default.nix            | 73 -------------------
 pkgs/by-name/pi/pianobooster/package.nix      | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 73 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/audio/pianobooster/default.nix
 create mode 100644 pkgs/by-name/pi/pianobooster/package.nix

diff --git a/pkgs/applications/audio/pianobooster/default.nix b/pkgs/applications/audio/pianobooster/default.nix
deleted file mode 100644
index 3ec19cf487dc..000000000000
--- a/pkgs/applications/audio/pianobooster/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  qttools,
-  alsa-lib,
-  ftgl,
-  libGLU,
-  qtbase,
-  rtmidi,
-  libjack2,
-  fluidsynth,
-  soundfont-fluid,
-  unzip,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pianobooster";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "pianobooster";
-    repo = "PianoBooster";
-    rev = "v${version}";
-    hash = "sha256-1WOlAm/HXSL6QK0Kd1mnFEZxxpMseTG+6WzgMNWt+RA=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/Settings.cpp src/GuiMidiSetupDialog.cpp \
-      --replace "/usr/share/soundfonts" "${soundfont-fluid}/share/soundfonts" \
-      --replace "FluidR3_GM.sf2" "FluidR3_GM2-2.sf2"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    ftgl
-    libGLU
-    qtbase
-    rtmidi
-    libjack2
-    fluidsynth
-  ];
-
-  cmakeFlags = [
-    "-DOpenGL_GL_PREFERENCE=GLVND"
-    "-DUSE_JACK=ON"
-  ];
-
-  postInstall = ''
-    qtWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ unzip ]}"
-    )
-  '';
-
-  meta = with lib; {
-    description = "MIDI file player that teaches you how to play the piano";
-    mainProgram = "pianobooster";
-    homepage = "https://github.com/pianobooster/PianoBooster";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
-  };
-}
diff --git a/pkgs/by-name/pi/pianobooster/package.nix b/pkgs/by-name/pi/pianobooster/package.nix
new file mode 100644
index 000000000000..3ec19cf487dc
--- /dev/null
+++ b/pkgs/by-name/pi/pianobooster/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qttools,
+  alsa-lib,
+  ftgl,
+  libGLU,
+  qtbase,
+  rtmidi,
+  libjack2,
+  fluidsynth,
+  soundfont-fluid,
+  unzip,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pianobooster";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "pianobooster";
+    repo = "PianoBooster";
+    rev = "v${version}";
+    hash = "sha256-1WOlAm/HXSL6QK0Kd1mnFEZxxpMseTG+6WzgMNWt+RA=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/Settings.cpp src/GuiMidiSetupDialog.cpp \
+      --replace "/usr/share/soundfonts" "${soundfont-fluid}/share/soundfonts" \
+      --replace "FluidR3_GM.sf2" "FluidR3_GM2-2.sf2"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qttools
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    ftgl
+    libGLU
+    qtbase
+    rtmidi
+    libjack2
+    fluidsynth
+  ];
+
+  cmakeFlags = [
+    "-DOpenGL_GL_PREFERENCE=GLVND"
+    "-DUSE_JACK=ON"
+  ];
+
+  postInstall = ''
+    qtWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ unzip ]}"
+    )
+  '';
+
+  meta = with lib; {
+    description = "MIDI file player that teaches you how to play the piano";
+    mainProgram = "pianobooster";
+    homepage = "https://github.com/pianobooster/PianoBooster";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ orivej ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf286aadb46b..901d2fecccab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13411,8 +13411,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  pianobooster = qt5.callPackage ../applications/audio/pianobooster { };
-
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
   pidginPackages = recurseIntoAttrs (
