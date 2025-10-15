From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rclone-browser: move to pkgs/by-name
Date: Wed, 15 Oct 2025 18:03:38 +0000
Message-ID: <452329.patch.1b168e31013d@nixpkgs.nixlore.dev>
In-Reply-To: <452329@nixpkgs.nixlore.dev>
References: <452329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452329/commits/1b168e31013d222969f2b9758a6806d38b9e9d2d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/rclone/browser.nix        | 48 -------------------
 pkgs/by-name/rc/rclone-browser/package.nix    | 47 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/rclone/browser.nix
 create mode 100644 pkgs/by-name/rc/rclone-browser/package.nix

diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
deleted file mode 100644
index a6f1316c764c..000000000000
--- a/pkgs/applications/networking/sync/rclone/browser.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  wrapQtAppsHook,
-  qtbase,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rclone-browser";
-  version = "1.8.0";
-
-  src = fetchFromGitHub {
-    owner = "kapitainsky";
-    repo = "RcloneBrowser";
-    tag = version;
-    hash = "sha256-Y0QFzpvAV01k9fYN5iMpxd8A+ThLePDtxdG7eX2bk5E=";
-  };
-
-  patches = [
-    # patch for Qt 5.15, https://github.com/kapitainsky/RcloneBrowser/pull/126
-    (fetchpatch {
-      url = "https://github.com/kapitainsky/RcloneBrowser/commit/ce9cf52e9c584a2cc85a5fa814b0fd7fa9cf0152.patch";
-      hash = "sha256-iAEeYDqW//CvSsu7j0B+aLMeIgr3NiKT2vVgVakTpFo=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ];
-
-  buildInputs = [ qtbase ];
-
-  meta = {
-    changelog = "https://github.com/kapitainsky/RcloneBrowser/blob/${src.tag}/CHANGELOG.md";
-    homepage = "https://github.com/kapitainsky/RcloneBrowser";
-    description = "Graphical Frontend to Rclone written in Qt";
-    mainProgram = "rclone-browser";
-    license = lib.licenses.unlicense;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/by-name/rc/rclone-browser/package.nix b/pkgs/by-name/rc/rclone-browser/package.nix
new file mode 100644
index 000000000000..ddb7109bda79
--- /dev/null
+++ b/pkgs/by-name/rc/rclone-browser/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rclone-browser";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "kapitainsky";
+    repo = "RcloneBrowser";
+    tag = version;
+    hash = "sha256-Y0QFzpvAV01k9fYN5iMpxd8A+ThLePDtxdG7eX2bk5E=";
+  };
+
+  patches = [
+    # patch for Qt 5.15, https://github.com/kapitainsky/RcloneBrowser/pull/126
+    (fetchpatch {
+      url = "https://github.com/kapitainsky/RcloneBrowser/commit/ce9cf52e9c584a2cc85a5fa814b0fd7fa9cf0152.patch";
+      hash = "sha256-iAEeYDqW//CvSsu7j0B+aLMeIgr3NiKT2vVgVakTpFo=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ];
+
+  buildInputs = [ qt5.qtbase ];
+
+  meta = {
+    changelog = "https://github.com/kapitainsky/RcloneBrowser/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/kapitainsky/RcloneBrowser";
+    description = "Graphical Frontend to Rclone written in Qt";
+    mainProgram = "rclone-browser";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 294a73b11b90..89a6a84456b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12366,8 +12366,6 @@ with pkgs;
 
   rclone = callPackage ../applications/networking/sync/rclone { };
 
-  rclone-browser = libsForQt5.callPackage ../applications/networking/sync/rclone/browser.nix { };
-
   reaper = callPackage ../applications/audio/reaper {
     jackLibrary = libjack2; # Another option is "pipewire.jack".
     ffmpeg = ffmpeg_4-headless;
