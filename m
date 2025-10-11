From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] systemdgenie: migrate to by-name
Date: Sat, 11 Oct 2025 18:50:01 +0000
Message-ID: <451085.patch.c98b9ab2aa1f@nixpkgs.nixlore.dev>
In-Reply-To: <451085@nixpkgs.nixlore.dev>
References: <451085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451085/commits/c98b9ab2aa1ff7dfcb3b3853298569a27145ce21
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/systemdgenie/default.nix           | 49 -------------------
 pkgs/by-name/sy/systemdgenie/package.nix      | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/system/systemdgenie/default.nix
 create mode 100644 pkgs/by-name/sy/systemdgenie/package.nix

diff --git a/pkgs/applications/system/systemdgenie/default.nix b/pkgs/applications/system/systemdgenie/default.nix
deleted file mode 100644
index bb4b43072d40..000000000000
--- a/pkgs/applications/system/systemdgenie/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  lib,
-  cmake,
-  fetchFromGitLab,
-  kdePackages,
-  pkg-config,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation {
-  pname = "systemdgenie";
-  version = "0.99.0-unstable-2025-10-11";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    repo = "SystemdGenie";
-    owner = "system";
-    rev = "dcfd937a711fb124da6c717c51334dbbb430e48e";
-    hash = "sha256-X/qUWStT3vRvJNQMdzUV818bsZkbxaaAd7RHJcK+WEE=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    kdePackages.extra-cmake-modules
-    kdePackages.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kdePackages.kirigami-addons
-    kdePackages.kio
-    kdePackages.ktexteditor
-    kdePackages.kxmlgui
-  ];
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-
-  meta = {
-    description = "Systemd management utility";
-    mainProgram = "systemdgenie";
-    homepage = "https://kde.org";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.pasqui23 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/sy/systemdgenie/package.nix b/pkgs/by-name/sy/systemdgenie/package.nix
new file mode 100644
index 000000000000..bb4b43072d40
--- /dev/null
+++ b/pkgs/by-name/sy/systemdgenie/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  cmake,
+  fetchFromGitLab,
+  kdePackages,
+  pkg-config,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "systemdgenie";
+  version = "0.99.0-unstable-2025-10-11";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    repo = "SystemdGenie";
+    owner = "system";
+    rev = "dcfd937a711fb124da6c717c51334dbbb430e48e";
+    hash = "sha256-X/qUWStT3vRvJNQMdzUV818bsZkbxaaAd7RHJcK+WEE=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.kirigami-addons
+    kdePackages.kio
+    kdePackages.ktexteditor
+    kdePackages.kxmlgui
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Systemd management utility";
+    mainProgram = "systemdgenie";
+    homepage = "https://kde.org";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.pasqui23 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c79729bb9f3a..3cd3e1caba9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4096,8 +4096,6 @@ with pkgs;
     w3m = w3m-batch;
   };
 
-  systemdgenie = callPackage ../applications/system/systemdgenie { };
-
   tartube = callPackage ../applications/video/tartube { };
 
   tartube-yt-dlp = callPackage ../applications/video/tartube {
