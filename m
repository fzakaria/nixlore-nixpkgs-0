From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zombietrackergps: move to by-name
Date: Tue, 05 Aug 2025 04:20:03 +0000
Message-ID: <431086.patch.1a020d050913@nixpkgs.nixlore.dev>
In-Reply-To: <431086@nixpkgs.nixlore.dev>
References: <431086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431086/commits/1a020d050913a838ad59d40c69707f222c577090
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gis/zombietrackergps/default.nix          | 56 -------------------
 pkgs/by-name/zo/zombietrackergps/package.nix  | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/gis/zombietrackergps/default.nix
 create mode 100644 pkgs/by-name/zo/zombietrackergps/package.nix

diff --git a/pkgs/applications/gis/zombietrackergps/default.nix b/pkgs/applications/gis/zombietrackergps/default.nix
deleted file mode 100644
index 46660eef0d97..000000000000
--- a/pkgs/applications/gis/zombietrackergps/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  gitUpdater,
-  cmake,
-  libsForQt5,
-}:
-stdenv.mkDerivation {
-  pname = "zombietrackergps";
-  version = "1.15";
-
-  src = fetchFromGitLab {
-    owner = "ldutils-projects";
-    repo = "zombietrackergps";
-    # latest revision is not tagged upstream, use commit sha in the meantime
-    #rev = "v_${version}";
-    rev = "cc75d5744965cc6973323f5bb77f00b0b0153dce";
-    hash = "sha256-z/LFNRFdQQFxEWyAjcuGezRbTsv8z6Q6fK8NLjP4HNM=";
-  };
-
-  buildInputs = with libsForQt5; [
-    marble.dev
-    qtbase
-    qtcharts
-    qtsvg
-    qtwebengine
-    ldutils
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  preConfigure = ''
-    export LANG=en_US.UTF-8
-  '';
-
-  cmakeFlags = [
-    "-DLDUTILS_ROOT=${libsForQt5.ldutils}"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v_";
-  };
-
-  meta = {
-    description = "GPS track manager for Qt using KDE Marble maps";
-    homepage = "https://www.zombietrackergps.net/ztgps/";
-    changelog = "https://www.zombietrackergps.net/ztgps/history.html";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ sohalt ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/zo/zombietrackergps/package.nix b/pkgs/by-name/zo/zombietrackergps/package.nix
new file mode 100644
index 000000000000..46660eef0d97
--- /dev/null
+++ b/pkgs/by-name/zo/zombietrackergps/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  gitUpdater,
+  cmake,
+  libsForQt5,
+}:
+stdenv.mkDerivation {
+  pname = "zombietrackergps";
+  version = "1.15";
+
+  src = fetchFromGitLab {
+    owner = "ldutils-projects";
+    repo = "zombietrackergps";
+    # latest revision is not tagged upstream, use commit sha in the meantime
+    #rev = "v_${version}";
+    rev = "cc75d5744965cc6973323f5bb77f00b0b0153dce";
+    hash = "sha256-z/LFNRFdQQFxEWyAjcuGezRbTsv8z6Q6fK8NLjP4HNM=";
+  };
+
+  buildInputs = with libsForQt5; [
+    marble.dev
+    qtbase
+    qtcharts
+    qtsvg
+    qtwebengine
+    ldutils
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  preConfigure = ''
+    export LANG=en_US.UTF-8
+  '';
+
+  cmakeFlags = [
+    "-DLDUTILS_ROOT=${libsForQt5.ldutils}"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v_";
+  };
+
+  meta = {
+    description = "GPS track manager for Qt using KDE Marble maps";
+    homepage = "https://www.zombietrackergps.net/ztgps/";
+    changelog = "https://www.zombietrackergps.net/ztgps/history.html";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sohalt ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a80b413358e..836a5581009f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11580,8 +11580,6 @@ with pkgs;
     wxGTK = wxGTK32;
   };
 
-  zombietrackergps = callPackage ../applications/gis/zombietrackergps { };
-
   ### APPLICATIONS
 
   _2bwm = callPackage ../applications/window-managers/2bwm {
