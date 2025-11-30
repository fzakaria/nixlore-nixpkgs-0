From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adwaita-qt: migrate to by-name
Date: Sun, 30 Nov 2025 14:37:52 +0000
Message-ID: <466580.patch.4ce94103bd2b@nixpkgs.nixlore.dev>
In-Reply-To: <466580@nixpkgs.nixlore.dev>
References: <466580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466580/commits/4ce94103bd2b0a6ddf59620355622ad001d8a266
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adwaita-qt/package.nix  | 72 ++++++++++++++++++++++++
 pkgs/by-name/ad/adwaita-qt6/package.nix |  7 +++
 pkgs/data/themes/adwaita-qt/default.nix | 73 -------------------------
 pkgs/top-level/all-packages.nix         |  6 --
 4 files changed, 79 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/ad/adwaita-qt/package.nix
 create mode 100644 pkgs/by-name/ad/adwaita-qt6/package.nix
 delete mode 100644 pkgs/data/themes/adwaita-qt/default.nix

diff --git a/pkgs/by-name/ad/adwaita-qt/package.nix b/pkgs/by-name/ad/adwaita-qt/package.nix
new file mode 100644
index 000000000000..bfa229339440
--- /dev/null
+++ b/pkgs/by-name/ad/adwaita-qt/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  ninja,
+  qt5,
+  qt6,
+  libxcb,
+  useQt6 ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "adwaita-qt";
+  version = "1.4.2";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "FedoraQt";
+    repo = "adwaita-qt";
+    rev = version;
+    sha256 = "sha256-K/+SL52C+M2OC4NL+mhBnm/9BwH0KNNTGIDmPwuUwkM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libxcb
+  ]
+  ++ lib.optionals (!useQt6) [
+    qt5.qtx11extras
+  ]
+  ++ lib.optionals useQt6 [
+    qt6.qtwayland
+  ];
+
+  # Qt setup hook complains about missing `wrapQtAppsHook` otherwise.
+  dontWrapQtApps = true;
+
+  cmakeFlags = lib.optionals useQt6 [
+    "-DUSE_QT6=true"
+  ];
+
+  postPatch = ''
+    # Fix plugin dir
+    substituteInPlace src/style/CMakeLists.txt \
+       --replace "DESTINATION \"\''${QT_PLUGINS_DIR}/styles" "DESTINATION \"$qtPluginPrefix/styles"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Style to bend Qt applications to look like they belong into GNOME Shell";
+    homepage = "https://github.com/FedoraQt/adwaita-qt";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ad/adwaita-qt6/package.nix b/pkgs/by-name/ad/adwaita-qt6/package.nix
new file mode 100644
index 000000000000..8fd0d1c8725c
--- /dev/null
+++ b/pkgs/by-name/ad/adwaita-qt6/package.nix
@@ -0,0 +1,7 @@
+{
+  adwaita-qt,
+}:
+
+adwaita-qt.override {
+  useQt6 = true;
+}
diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
deleted file mode 100644
index aa80c27297ad..000000000000
--- a/pkgs/data/themes/adwaita-qt/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-  cmake,
-  ninja,
-  qtbase,
-  qtwayland,
-  qt5,
-  libxcb,
-  useQt6 ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "adwaita-qt";
-  version = "1.4.2";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "FedoraQt";
-    repo = "adwaita-qt";
-    rev = version;
-    sha256 = "sha256-K/+SL52C+M2OC4NL+mhBnm/9BwH0KNNTGIDmPwuUwkM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtbase
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libxcb
-  ]
-  ++ lib.optionals (!useQt6) [
-    qt5.qtx11extras
-  ]
-  ++ lib.optionals useQt6 [
-    qtwayland
-  ];
-
-  # Qt setup hook complains about missing `wrapQtAppsHook` otherwise.
-  dontWrapQtApps = true;
-
-  cmakeFlags = lib.optionals useQt6 [
-    "-DUSE_QT6=true"
-  ];
-
-  postPatch = ''
-    # Fix plugin dir
-    substituteInPlace src/style/CMakeLists.txt \
-       --replace "DESTINATION \"\''${QT_PLUGINS_DIR}/styles" "DESTINATION \"$qtPluginPrefix/styles"
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Style to bend Qt applications to look like they belong into GNOME Shell";
-    homepage = "https://github.com/FedoraQt/adwaita-qt";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a786b2e13f0..6516a9a8e7f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9331,12 +9331,6 @@ with pkgs;
 
   ### DATA
 
-  adwaita-qt = libsForQt5.callPackage ../data/themes/adwaita-qt { };
-
-  adwaita-qt6 = qt6Packages.callPackage ../data/themes/adwaita-qt {
-    useQt6 = true;
-  };
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
   docbook_sgml_dtd_31 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix { };
