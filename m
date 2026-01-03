From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bino3d: move to by-name
Date: Sat, 03 Jan 2026 02:59:20 +0000
Message-ID: <476484.patch.41ea8ccd38bb@nixpkgs.nixlore.dev>
In-Reply-To: <476484@nixpkgs.nixlore.dev>
References: <476484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476484/commits/41ea8ccd38bbf7c89644e2aa28e0bac32b80f566
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/bino3d/default.nix | 49 ----------------------
 pkgs/by-name/bi/bino3d/package.nix         | 46 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 46 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/video/bino3d/default.nix
 create mode 100644 pkgs/by-name/bi/bino3d/package.nix

diff --git a/pkgs/applications/video/bino3d/default.nix b/pkgs/applications/video/bino3d/default.nix
deleted file mode 100644
index 733e0869500c..000000000000
--- a/pkgs/applications/video/bino3d/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  cmake,
-  ninja,
-  pkg-config,
-  pandoc,
-  wrapQtAppsHook,
-  qtbase,
-  qtmultimedia,
-  qttools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bino";
-  version = "2.5";
-
-  src = fetchgit {
-    url = "https://git.marlam.de/git/bino.git";
-    rev = "bino-${finalAttrs.version}";
-    hash = "sha256-vGPbSYTfRy414xVcLIvOnN4Te36HWVz7DQegNhYb3u4=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    pandoc
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qttools
-    # The optional QVR dependency is not currently packaged.
-  ];
-
-  meta = {
-    description = "Video player with a focus on 3D and Virtual Reality";
-    homepage = "https://bino3d.org/";
-    sourceProvenance = [ lib.sourceTypes.fromSource ];
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    mainProgram = "bino";
-  };
-})
diff --git a/pkgs/by-name/bi/bino3d/package.nix b/pkgs/by-name/bi/bino3d/package.nix
new file mode 100644
index 000000000000..eb8237128034
--- /dev/null
+++ b/pkgs/by-name/bi/bino3d/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  ninja,
+  pkg-config,
+  pandoc,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bino";
+  version = "2.5";
+
+  src = fetchgit {
+    url = "https://git.marlam.de/git/bino.git";
+    rev = "bino-${finalAttrs.version}";
+    hash = "sha256-vGPbSYTfRy414xVcLIvOnN4Te36HWVz7DQegNhYb3u4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    pandoc
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qttools
+    # The optional QVR dependency is not currently packaged.
+  ];
+
+  meta = {
+    description = "Video player with a focus on 3D and Virtual Reality";
+    homepage = "https://bino3d.org/";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    mainProgram = "bino";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bce7e6e5c84..5dee24d22fe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10328,8 +10328,6 @@ with pkgs;
 
   bfcal = libsForQt5.callPackage ../applications/misc/bfcal { };
 
-  bino3d = qt6Packages.callPackage ../applications/video/bino3d { };
-
   bitlbee = callPackage ../applications/networking/instant-messengers/bitlbee { };
   bitlbee-plugins = callPackage ../applications/networking/instant-messengers/bitlbee/plugins.nix { };
 
