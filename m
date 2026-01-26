From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] kio-fuse: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:27 +0000
Message-ID: <483842.patch.5a0b3ee95a79@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/5a0b3ee95a7986ec9ce11b39246330973ef47962
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ki/kio-fuse/package.nix        | 39 ++++++++++++++++++++
 pkgs/tools/filesystems/kio-fuse/default.nix | 40 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 39 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ki/kio-fuse/package.nix
 delete mode 100644 pkgs/tools/filesystems/kio-fuse/default.nix

diff --git a/pkgs/by-name/ki/kio-fuse/package.nix b/pkgs/by-name/ki/kio-fuse/package.nix
new file mode 100644
index 000000000000..298c7b1ccc49
--- /dev/null
+++ b/pkgs/by-name/ki/kio-fuse/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  extra-cmake-modules,
+  libsForQt5,
+  fuse3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kio-fuse";
+  version = "5.1.0";
+
+  src = fetchgit {
+    url = "https://invent.kde.org/system/kio-fuse.git";
+    hash = "sha256-xVeDNkSeHCk86L07lPVokSgHNkye2tnLoCkdw4g2Jv0=";
+    rev = "v${version}";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.kio
+    fuse3
+  ];
+
+  meta = {
+    description = "FUSE Interface for KIO";
+    homepage = "https://invent.kde.org/system/kio-fuse";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ _1000teslas ];
+  };
+}
diff --git a/pkgs/tools/filesystems/kio-fuse/default.nix b/pkgs/tools/filesystems/kio-fuse/default.nix
deleted file mode 100644
index 3a3406866235..000000000000
--- a/pkgs/tools/filesystems/kio-fuse/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  kio,
-  fuse3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kio-fuse";
-  version = "5.1.0";
-
-  src = fetchgit {
-    url = "https://invent.kde.org/system/kio-fuse.git";
-    hash = "sha256-xVeDNkSeHCk86L07lPVokSgHNkye2tnLoCkdw4g2Jv0=";
-    rev = "v${version}";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kio
-    fuse3
-  ];
-
-  meta = {
-    description = "FUSE Interface for KIO";
-    homepage = "https://invent.kde.org/system/kio-fuse";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ _1000teslas ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd589434b254..e255c086aadf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2815,8 +2815,6 @@ with pkgs;
 
   keybase-gui = callPackage ../tools/security/keybase/gui.nix { };
 
-  kio-fuse = libsForQt5.callPackage ../tools/filesystems/kio-fuse { };
-
   krunvm = callPackage ../applications/virtualization/krunvm {
     inherit (darwin) sigtool;
   };
