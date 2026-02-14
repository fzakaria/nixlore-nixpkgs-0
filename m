From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sfxr-qt: move to by-name/
Date: Sat, 14 Feb 2026 06:59:47 +0000
Message-ID: <490317.patch.18913e8158f3@nixpkgs.nixlore.dev>
In-Reply-To: <490317@nixpkgs.nixlore.dev>
References: <490317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490317/commits/18913e8158f31747fc2e70a7181b80ad1b7c4695
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sfxr-qt/default.nix   | 71 -------------------
 .../test-export-square-wave/default.nix       |  6 --
 .../test-export-square-wave/input.sfxj        | 29 --------
 pkgs/by-name/sf/sfxr-qt/package.nix           | 68 ++++++++++++++++++
 .../test-export-square-wave/default.nix       |  6 ++
 .../test-export-square-wave/input.sfxj        | 29 ++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 103 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/applications/audio/sfxr-qt/default.nix
 delete mode 100644 pkgs/applications/audio/sfxr-qt/test-export-square-wave/default.nix
 delete mode 100644 pkgs/applications/audio/sfxr-qt/test-export-square-wave/input.sfxj
 create mode 100644 pkgs/by-name/sf/sfxr-qt/package.nix
 create mode 100644 pkgs/by-name/sf/sfxr-qt/test-export-square-wave/default.nix
 create mode 100644 pkgs/by-name/sf/sfxr-qt/test-export-square-wave/input.sfxj

diff --git a/pkgs/applications/audio/sfxr-qt/default.nix b/pkgs/applications/audio/sfxr-qt/default.nix
deleted file mode 100644
index dcd07bbe57c2..000000000000
--- a/pkgs/applications/audio/sfxr-qt/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  qtbase,
-  qtquickcontrols2,
-  SDL,
-  python3,
-  catch2_3,
-  callPackage,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sfxr-qt";
-  version = "1.5.1";
-
-  src = fetchFromGitHub {
-    owner = "agateau";
-    repo = "sfxr-qt";
-    rev = finalAttrs.version;
-    hash = "sha256-JAWDk7mGkPtQ5yaA6UT9hlAy770MHrTBhBP9G8UqFKg=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    (python3.withPackages (
-      pp: with pp; [
-        pyyaml
-        jinja2
-        setuptools
-      ]
-    ))
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtquickcontrols2
-    SDL
-  ];
-
-  checkInputs = [
-    catch2_3
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "USE_SYSTEM_CATCH2" true)
-  ];
-
-  doCheck = true;
-
-  passthru.tests = {
-    export-square-wave = callPackage ./test-export-square-wave { };
-    sfxr-qt-starts = nixosTests.sfxr-qt;
-  };
-
-  meta = {
-    homepage = "https://github.com/agateau/sfxr-qt";
-    description = "Sound effect generator, QtQuick port of sfxr";
-    mainProgram = "sfxr-qt";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ fgaz ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/audio/sfxr-qt/test-export-square-wave/default.nix b/pkgs/applications/audio/sfxr-qt/test-export-square-wave/default.nix
deleted file mode 100644
index eea0d0743e6a..000000000000
--- a/pkgs/applications/audio/sfxr-qt/test-export-square-wave/default.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ runCommand, sfxr-qt }:
-
-runCommand "sfxr-qt-test-export-square-wave" ''
-  mkdir $out
-  ${sfxr-qt}/bin/sfxr-qt --export --output $out/output.wav ${./input.sfxj}
-''
diff --git a/pkgs/applications/audio/sfxr-qt/test-export-square-wave/input.sfxj b/pkgs/applications/audio/sfxr-qt/test-export-square-wave/input.sfxj
deleted file mode 100644
index 5ffd33b93f97..000000000000
--- a/pkgs/applications/audio/sfxr-qt/test-export-square-wave/input.sfxj
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-    "properties": {
-        "attackTime": 0,
-        "baseFrequency": 1,
-        "changeAmount": 0,
-        "changeSpeed": 0,
-        "decayTime": 1,
-        "deltaSlide": 0,
-        "dutySweep": 0,
-        "hpFilterCutoff": 0,
-        "hpFilterCutoffSweep": 0,
-        "lpFilterCutoff": 1,
-        "lpFilterCutoffSweep": 0,
-        "lpFilterResonance": 0,
-        "minFrequency": 0,
-        "phaserOffset": 0,
-        "phaserSweep": 0,
-        "repeatSpeed": 0,
-        "slide": 0,
-        "squareDuty": 0,
-        "sustainPunch": 0,
-        "sustainTime": 1,
-        "vibratoDepth": 0,
-        "vibratoSpeed": 0,
-        "volume": 1,
-        "waveForm": "Square"
-    },
-    "version": 1
-}
diff --git a/pkgs/by-name/sf/sfxr-qt/package.nix b/pkgs/by-name/sf/sfxr-qt/package.nix
new file mode 100644
index 000000000000..3395549600e2
--- /dev/null
+++ b/pkgs/by-name/sf/sfxr-qt/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  cmake,
+  SDL,
+  python3,
+  catch2_3,
+  callPackage,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sfxr-qt";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "agateau";
+    repo = "sfxr-qt";
+    rev = finalAttrs.version;
+    hash = "sha256-JAWDk7mGkPtQ5yaA6UT9hlAy770MHrTBhBP9G8UqFKg=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.extra-cmake-modules
+    (python3.withPackages (
+      pp: with pp; [
+        pyyaml
+        jinja2
+        setuptools
+      ]
+    ))
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtquickcontrols2
+    SDL
+  ];
+
+  checkInputs = [
+    catch2_3
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_CATCH2" true)
+  ];
+
+  doCheck = true;
+
+  passthru.tests = {
+    export-square-wave = callPackage ./test-export-square-wave { };
+    sfxr-qt-starts = nixosTests.sfxr-qt;
+  };
+
+  meta = {
+    homepage = "https://github.com/agateau/sfxr-qt";
+    description = "Sound effect generator, QtQuick port of sfxr";
+    mainProgram = "sfxr-qt";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/sf/sfxr-qt/test-export-square-wave/default.nix b/pkgs/by-name/sf/sfxr-qt/test-export-square-wave/default.nix
new file mode 100644
index 000000000000..eea0d0743e6a
--- /dev/null
+++ b/pkgs/by-name/sf/sfxr-qt/test-export-square-wave/default.nix
@@ -0,0 +1,6 @@
+{ runCommand, sfxr-qt }:
+
+runCommand "sfxr-qt-test-export-square-wave" ''
+  mkdir $out
+  ${sfxr-qt}/bin/sfxr-qt --export --output $out/output.wav ${./input.sfxj}
+''
diff --git a/pkgs/by-name/sf/sfxr-qt/test-export-square-wave/input.sfxj b/pkgs/by-name/sf/sfxr-qt/test-export-square-wave/input.sfxj
new file mode 100644
index 000000000000..5ffd33b93f97
--- /dev/null
+++ b/pkgs/by-name/sf/sfxr-qt/test-export-square-wave/input.sfxj
@@ -0,0 +1,29 @@
+{
+    "properties": {
+        "attackTime": 0,
+        "baseFrequency": 1,
+        "changeAmount": 0,
+        "changeSpeed": 0,
+        "decayTime": 1,
+        "deltaSlide": 0,
+        "dutySweep": 0,
+        "hpFilterCutoff": 0,
+        "hpFilterCutoffSweep": 0,
+        "lpFilterCutoff": 1,
+        "lpFilterCutoffSweep": 0,
+        "lpFilterResonance": 0,
+        "minFrequency": 0,
+        "phaserOffset": 0,
+        "phaserSweep": 0,
+        "repeatSpeed": 0,
+        "slide": 0,
+        "squareDuty": 0,
+        "sustainPunch": 0,
+        "sustainTime": 1,
+        "vibratoDepth": 0,
+        "vibratoSpeed": 0,
+        "volume": 1,
+        "waveForm": "Square"
+    },
+    "version": 1
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20c08ad95bae..1874ca661f63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10662,8 +10662,6 @@ with pkgs;
 
   scantailor-universal = callPackage ../applications/graphics/scantailor/universal.nix { };
 
-  sfxr-qt = libsForQt5.callPackage ../applications/audio/sfxr-qt { };
-
   stag = callPackage ../applications/misc/stag {
     curses = ncurses;
   };
