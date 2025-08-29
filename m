From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qolibri: move to by-name, switch to Qt6
Date: Fri, 29 Aug 2025 19:18:43 +0000
Message-ID: <438354.patch.e2ad57d487ac@nixpkgs.nixlore.dev>
In-Reply-To: <438354@nixpkgs.nixlore.dev>
References: <438354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438354/commits/e2ad57d487acab81377249ec17e389623aa0e6bd
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qolibri/default.nix | 63 ----------------------
 pkgs/by-name/qo/qolibri/package.nix        | 63 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/misc/qolibri/default.nix
 create mode 100644 pkgs/by-name/qo/qolibri/package.nix

diff --git a/pkgs/applications/misc/qolibri/default.nix b/pkgs/applications/misc/qolibri/default.nix
deleted file mode 100644
index 636344ebffd6..000000000000
--- a/pkgs/applications/misc/qolibri/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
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
-stdenv.mkDerivation {
-  pname = "qolibri";
-  version = "2.1.5-unstable-2025-01-18";
-
-  src = fetchFromGitHub {
-    owner = "mvf";
-    repo = "qolibri";
-    rev = "edc0683915c0a99872a4c04ff53afe0f5df101fb";
-    hash = "sha256-RPcA9pPbd86gJtoHxalDKze0t8DNg/uVQYp9eYTxxyc=";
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
-    (lib.cmakeOptionType "filepath" "QOLIBRI_EB_SOURCE_DIR"
-      "${fetchFromGitHub {
-        owner = "mvf";
-        repo = "eb";
-        rev = "58e1c3bb9847ed5d05863f478f21e7a8ca3d74c8";
-        hash = "sha256-gZP+2P6fFADWht2c0hXmljVJQX8RpCq2mWP+KDi+GzE=";
-      }}"
-    )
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
-  meta = {
-    description = "EPWING reader for viewing Japanese dictionaries";
-    homepage = "https://github.com/mvf/qolibri";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.azahi ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64; # Looks like a libcxx version mismatch problem.
-    mainProgram = "qolibri";
-  };
-}
diff --git a/pkgs/by-name/qo/qolibri/package.nix b/pkgs/by-name/qo/qolibri/package.nix
new file mode 100644
index 000000000000..0d8e6088b5ba
--- /dev/null
+++ b/pkgs/by-name/qo/qolibri/package.nix
@@ -0,0 +1,63 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  ninja,
+  qt6Packages,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  pname = "qolibri";
+  version = "2.1.5-unstable-2025-01-18";
+
+  src = fetchFromGitHub {
+    owner = "mvf";
+    repo = "qolibri";
+    rev = "edc0683915c0a99872a4c04ff53afe0f5df101fb";
+    hash = "sha256-RPcA9pPbd86gJtoHxalDKze0t8DNg/uVQYp9eYTxxyc=";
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
+    (lib.cmakeOptionType "filepath" "QOLIBRI_EB_SOURCE_DIR"
+      "${fetchFromGitHub {
+        owner = "mvf";
+        repo = "eb";
+        rev = "58e1c3bb9847ed5d05863f478f21e7a8ca3d74c8";
+        hash = "sha256-gZP+2P6fFADWht2c0hXmljVJQX8RpCq2mWP+KDi+GzE=";
+      }}"
+    )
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
+  meta = {
+    description = "EPWING reader for viewing Japanese dictionaries";
+    homepage = "https://github.com/mvf/qolibri";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.azahi ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64; # Looks like a libcxx version mismatch problem.
+    mainProgram = "qolibri";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0f5f04f3b41..8d60a0a552f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8828,8 +8828,6 @@ with pkgs;
     inherit (lomiri) cmake-extras;
   };
 
-  qolibri = libsForQt5.callPackage ../applications/misc/qolibri { };
-
   quarto = callPackage ../development/libraries/quarto { };
 
   quartoMinimal = callPackage ../development/libraries/quarto {
