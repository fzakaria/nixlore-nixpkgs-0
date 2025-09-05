From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] qolibri: move to by-name, switch to Qt6
Date: Fri, 05 Sep 2025 23:21:39 +0000
Message-ID: <440540.patch.d44c6318124a@nixpkgs.nixlore.dev>
In-Reply-To: <440540@nixpkgs.nixlore.dev>
References: <440540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440540/commits/d44c6318124a5119d5661b8988bbde1456b94760
X-GitHub-Login: Nuxssss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2ad57d487acab81377249ec17e389623aa0e6bd)
---
 pkgs/applications/misc/qolibri/default.nix | 66 ----------------------
 pkgs/by-name/qo/qolibri/package.nix        | 66 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/misc/qolibri/default.nix
 create mode 100644 pkgs/by-name/qo/qolibri/package.nix

diff --git a/pkgs/applications/misc/qolibri/default.nix b/pkgs/applications/misc/qolibri/default.nix
deleted file mode 100644
index bd4dfaf58a85..000000000000
--- a/pkgs/applications/misc/qolibri/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  qttools,
-  qtwebengine,
-  wrapQtAppsHook,
-}:
-
-let
-  eb = fetchFromGitHub {
-    owner = "mvf";
-    repo = "eb";
-    rev = "58e1c3bb9847ed5d05863f478f21e7a8ca3d74c8";
-    hash = "sha256-gZP+2P6fFADWht2c0hXmljVJQX8RpCq2mWP+KDi+GzE=";
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "qolibri";
-  version = "2.1.5-unstable-2024-03-17";
-
-  src = fetchFromGitHub {
-    owner = "mvf";
-    repo = "qolibri";
-    rev = "99f0771184fcb2c5f47aad11c16002ebb8469a3f";
-    hash = "sha256-ArupqwejOO2YK9a3Ky0j20dIHs1jIqJksNIb4K2jwgI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtwebengine
-  ];
-
-  cmakeFlags = [
-    "-DQOLIBRI_EB_SOURCE_DIR=${eb}"
-  ];
-
-  postInstall = ''
-    install -Dm644 $src/qolibri.desktop -t $out/share/applications
-
-    for size in 16 32 48 64 128; do
-      install -Dm644 \
-        $src/images/qolibri-$size.png \
-        $out/share/icons/hicolor/''${size}x''${size}/apps/qolibri.png
-    done
-  '';
-
-  meta = with lib; {
-    description = "EPWING reader for viewing Japanese dictionaries";
-    homepage = "https://github.com/mvf/qolibri";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ azahi ];
-    platforms = platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64; # Looks like a libcxx version mismatch problem.
-    mainProgram = "qolibri";
-  };
-}
diff --git a/pkgs/by-name/qo/qolibri/package.nix b/pkgs/by-name/qo/qolibri/package.nix
new file mode 100644
index 000000000000..c7e8ec5ee395
--- /dev/null
+++ b/pkgs/by-name/qo/qolibri/package.nix
@@ -0,0 +1,66 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  ninja,
+  qt6Packages,
+  stdenv,
+}:
+
+let
+  eb = fetchFromGitHub {
+    owner = "mvf";
+    repo = "eb";
+    rev = "58e1c3bb9847ed5d05863f478f21e7a8ca3d74c8";
+    hash = "sha256-gZP+2P6fFADWht2c0hXmljVJQX8RpCq2mWP+KDi+GzE=";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "qolibri";
+  version = "2.1.5-unstable-2024-03-17";
+
+  src = fetchFromGitHub {
+    owner = "mvf";
+    repo = "qolibri";
+    rev = "99f0771184fcb2c5f47aad11c16002ebb8469a3f";
+    hash = "sha256-ArupqwejOO2YK9a3Ky0j20dIHs1jIqJksNIb4K2jwgI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qt6Packages.qttools
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6Packages.qt5compat
+    qt6Packages.qtmultimedia
+    qt6Packages.qtwebengine
+  ];
+
+  cmakeFlags = [
+    "-DQOLIBRI_EB_SOURCE_DIR=${eb}"
+  ];
+
+  postInstall = ''
+    install -Dm644 $src/qolibri.desktop -t $out/share/applications
+
+    for size in 16 32 48 64 128; do
+      install -Dm644 \
+        $src/images/qolibri-$size.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/qolibri.png
+    done
+  '';
+
+  meta = with lib; {
+    description = "EPWING reader for viewing Japanese dictionaries";
+    homepage = "https://github.com/mvf/qolibri";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ azahi ];
+    platforms = platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64; # Looks like a libcxx version mismatch problem.
+    mainProgram = "qolibri";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 077e1c4c4e1f..5c432f109499 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9453,8 +9453,6 @@ with pkgs;
     inherit (lomiri) cmake-extras;
   };
 
-  qolibri = libsForQt5.callPackage ../applications/misc/qolibri { };
-
   quarto = callPackage ../development/libraries/quarto { };
 
   quartoMinimal = callPackage ../development/libraries/quarto {
