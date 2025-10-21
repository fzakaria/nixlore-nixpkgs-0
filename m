From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] qjackctl: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:26 +0000
Message-ID: <454032.patch.3691402438fa@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/3691402438faaa7ac686cfc9e9d919b5fcc37efe
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qjackctl/default.nix | 57 --------------------
 pkgs/by-name/qj/qjackctl/package.nix         | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 56 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/audio/qjackctl/default.nix
 create mode 100644 pkgs/by-name/qj/qjackctl/package.nix

diff --git a/pkgs/applications/audio/qjackctl/default.nix b/pkgs/applications/audio/qjackctl/default.nix
deleted file mode 100644
index 49adf9fab6f9..000000000000
--- a/pkgs/applications/audio/qjackctl/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  alsa-lib,
-  libjack2,
-  dbus,
-  qtbase,
-  qttools,
-  qtx11extras,
-  # Enable jack session support
-  jackSession ? false,
-}:
-
-mkDerivation rec {
-  version = "0.9.91";
-  pname = "qjackctl";
-
-  # some dependencies such as killall have to be installed additionally
-
-  src = fetchFromGitHub {
-    owner = "rncbc";
-    repo = "qjackctl";
-    rev = "${pname}_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "sha256-YfdRyylU/ktFvsh18FjpnG9MkV1HxHJBhRnHWQ7I+hY=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtx11extras
-    qttools
-    alsa-lib
-    libjack2
-    dbus
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  cmakeFlags = [
-    "-DCONFIG_JACK_VERSION=1"
-    "-DCONFIG_JACK_SESSION=${toString jackSession}"
-  ];
-
-  meta = with lib; {
-    description = "Qt application to control the JACK sound server daemon";
-    mainProgram = "qjackctl";
-    homepage = "https://github.com/rncbc/qjackctl";
-    license = licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/qj/qjackctl/package.nix b/pkgs/by-name/qj/qjackctl/package.nix
new file mode 100644
index 000000000000..fc2a1cdd8bf4
--- /dev/null
+++ b/pkgs/by-name/qj/qjackctl/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  alsa-lib,
+  libjack2,
+  dbus,
+  libsForQt5,
+  # Enable jack session support
+  jackSession ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.9.91";
+  pname = "qjackctl";
+
+  # some dependencies such as killall have to be installed additionally
+
+  src = fetchFromGitHub {
+    owner = "rncbc";
+    repo = "qjackctl";
+    tag = "qjackctl_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-YfdRyylU/ktFvsh18FjpnG9MkV1HxHJBhRnHWQ7I+hY=";
+  };
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtx11extras
+    libsForQt5.qttools
+    alsa-lib
+    libjack2
+    dbus
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [
+    "-DCONFIG_JACK_VERSION=1"
+    "-DCONFIG_JACK_SESSION=${toString jackSession}"
+  ];
+
+  meta = {
+    description = "Qt application to control the JACK sound server daemon";
+    mainProgram = "qjackctl";
+    homepage = "https://github.com/rncbc/qjackctl";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 575e54cfa88f..4ce134137a6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12211,8 +12211,6 @@ with pkgs;
 
   wrapQemuBinfmtP = callPackage ../applications/virtualization/qemu/binfmt-p-wrapper.nix { };
 
-  qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
-
   qmediathekview = libsForQt5.callPackage ../applications/video/qmediathekview { };
 
   qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
