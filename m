From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] webcamoid: move to by-name
Date: Sat, 31 Jan 2026 21:26:40 +0000
Message-ID: <485734.patch.c5857e70ce20@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/c5857e70ce204d434cb63f3202d841709816133a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/webcamoid/default.nix | 60 -------------------
 pkgs/by-name/we/webcamoid/package.nix         | 57 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/video/webcamoid/default.nix
 create mode 100644 pkgs/by-name/we/webcamoid/package.nix

diff --git a/pkgs/applications/video/webcamoid/default.nix b/pkgs/applications/video/webcamoid/default.nix
deleted file mode 100644
index c6cdb9901948..000000000000
--- a/pkgs/applications/video/webcamoid/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  libxcb,
-  cmake,
-  qtbase,
-  qtdeclarative,
-  wrapQtAppsHook,
-  qtsvg,
-  ffmpeg,
-  gst_all_1,
-  libpulseaudio,
-  alsa-lib,
-  jack2,
-  v4l-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "webcamoid";
-  version = "9.3.0";
-
-  src = fetchFromGitHub {
-    owner = "webcamoid";
-    repo = "webcamoid";
-    tag = version;
-    hash = "sha256-KU5iJqCGbqTZebP5yWb5VcxRGcRjQYQHn+GP6W57D9I=";
-  };
-
-  buildInputs = [
-    libxcb
-    qtbase
-    qtdeclarative
-    qtsvg
-    ffmpeg
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    alsa-lib
-    libpulseaudio
-    jack2
-    v4l-utils
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    wrapQtAppsHook
-  ];
-
-  meta = {
-    description = "Webcam Capture Software";
-    longDescription = "Webcamoid is a full featured and multiplatform webcam suite.";
-    homepage = "https://github.com/webcamoid/webcamoid/";
-    license = with lib.licenses; [ gpl3Plus ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ robaca ];
-    mainProgram = "webcamoid";
-  };
-}
diff --git a/pkgs/by-name/we/webcamoid/package.nix b/pkgs/by-name/we/webcamoid/package.nix
new file mode 100644
index 000000000000..0af42d57267d
--- /dev/null
+++ b/pkgs/by-name/we/webcamoid/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libxcb,
+  cmake,
+  qt6,
+  ffmpeg,
+  gst_all_1,
+  libpulseaudio,
+  alsa-lib,
+  jack2,
+  v4l-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "webcamoid";
+  version = "9.3.0";
+
+  src = fetchFromGitHub {
+    owner = "webcamoid";
+    repo = "webcamoid";
+    tag = version;
+    hash = "sha256-KU5iJqCGbqTZebP5yWb5VcxRGcRjQYQHn+GP6W57D9I=";
+  };
+
+  buildInputs = [
+    libxcb
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    ffmpeg
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    alsa-lib
+    libpulseaudio
+    jack2
+    v4l-utils
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "Webcam Capture Software";
+    longDescription = "Webcamoid is a full featured and multiplatform webcam suite.";
+    homepage = "https://github.com/webcamoid/webcamoid/";
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ robaca ];
+    mainProgram = "webcamoid";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 905722874ae5..b2ba126c9ce6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11360,8 +11360,6 @@ with pkgs;
     ];
   };
 
-  webcamoid = qt6Packages.callPackage ../applications/video/webcamoid { };
-
   webssh = with python3Packages; toPythonApplication webssh;
 
   wrapWeechat = callPackage ../applications/networking/irc/weechat/wrapper.nix { };
