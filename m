From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] padthv1: move to by-name/
Date: Sat, 18 Oct 2025 15:24:57 +0000
Message-ID: <453254.patch.7836a7329671@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/7836a7329671b739fd27ff7080b65ab899e4ff11
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qsynth/default.nix | 48 ----------------------
 pkgs/by-name/qs/qsynth/package.nix         | 45 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 45 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/audio/qsynth/default.nix
 create mode 100644 pkgs/by-name/qs/qsynth/package.nix

diff --git a/pkgs/applications/audio/qsynth/default.nix b/pkgs/applications/audio/qsynth/default.nix
deleted file mode 100644
index 2b73e80a1732..000000000000
--- a/pkgs/applications/audio/qsynth/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  alsa-lib,
-  fluidsynth,
-  libjack2,
-  cmake,
-  pkg-config,
-  qtbase,
-  qttools,
-  qtx11extras,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qsynth";
-  version = "1.0.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/qsynth/${pname}-${version}.tar.gz";
-    hash = "sha256-z4l+Ku3oEQV3NunkogyxzaSKhFJuYhIxlExJsACcumY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    fluidsynth
-    libjack2
-    qtbase
-    qttools
-    qtx11extras
-  ];
-
-  meta = with lib; {
-    description = "Fluidsynth GUI";
-    mainProgram = "qsynth";
-    homepage = "https://sourceforge.net/projects/qsynth";
-    license = licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/qs/qsynth/package.nix b/pkgs/by-name/qs/qsynth/package.nix
new file mode 100644
index 000000000000..310ce39a4550
--- /dev/null
+++ b/pkgs/by-name/qs/qsynth/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib,
+  fluidsynth,
+  libjack2,
+  cmake,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qsynth";
+  version = "1.0.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/qsynth/qsynth-${finalAttrs.version}.tar.gz";
+    hash = "sha256-z4l+Ku3oEQV3NunkogyxzaSKhFJuYhIxlExJsACcumY=";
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
+    fluidsynth
+    libjack2
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    libsForQt5.qtx11extras
+  ];
+
+  meta = {
+    description = "Fluidsynth GUI";
+    mainProgram = "qsynth";
+    homepage = "https://sourceforge.net/projects/qsynth";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d7df523b0c5..0fcde01139ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12253,8 +12253,6 @@ with pkgs;
 
   qsudo = libsForQt5.callPackage ../applications/misc/qsudo { };
 
-  qsynth = libsForQt5.callPackage ../applications/audio/qsynth { };
-
   qtbitcointrader = libsForQt5.callPackage ../applications/misc/qtbitcointrader { };
 
   qtemu = libsForQt5.callPackage ../applications/virtualization/qtemu { };
