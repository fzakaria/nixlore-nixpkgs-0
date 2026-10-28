From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-desktop-portal-hyprland: 1.4.1 -> 1.5.0
Date: Wed, 28 Oct 2026 11:12:56 +0000
Message-ID: <580005.patch.1b4b92c3af3e@nixpkgs.nixlore.dev>
In-Reply-To: <580005@nixpkgs.nixlore.dev>
References: <580005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580005/commits/1b4b92c3af3ec1bff53c1a91d8db6d20a9a54b6a
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xdg-desktop-portal-hyprland/default.nix   | 107 ------------------
 .../xdg-desktop-portal-hyprland/package.nix   | 105 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  12 --
 3 files changed, 105 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix

diff --git a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
deleted file mode 100644
index bcac2762781f..000000000000
--- a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  makeWrapper,
-  pkg-config,
-  wrapQtAppsHook,
-  nix-update-script,
-  grim,
-  hyprland,
-  hyprland-protocols,
-  hyprlang,
-  hyprutils,
-  hyprwayland-scanner,
-  libdrm,
-  libgbm,
-  pipewire,
-  qtbase,
-  qttools,
-  qtwayland,
-  sdbus-cpp_2,
-  slurp,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  debug ? false,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xdg-desktop-portal-hyprland";
-  version = "1.4.1";
-
-  src = fetchFromGitHub {
-    owner = "hyprwm";
-    repo = "xdg-desktop-portal-hyprland";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-sRAGZVUPgwxpx19uZwaSERa86g1AbsBUQ3SxhaRPgeg=";
-  };
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    pkg-config
-    wrapQtAppsHook
-    hyprwayland-scanner
-  ];
-
-  buildInputs = [
-    hyprland-protocols
-    hyprlang
-    hyprutils
-    libdrm
-    libgbm
-    pipewire
-    qtbase
-    qttools
-    qtwayland
-    sdbus-cpp_2
-    wayland
-    wayland-protocols
-    wayland-scanner
-  ];
-
-  cmakeBuildType = if debug then "Debug" else "RelWithDebInfo";
-
-  dontStrip = debug;
-  separateDebugInfo = !debug;
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    wrapProgramShell $out/bin/hyprland-share-picker \
-      "''${qtWrapperArgs[@]}" \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          slurp
-          hyprland
-        ]
-      }
-
-    wrapProgramShell $out/libexec/xdg-desktop-portal-hyprland \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          (placeholder "out")
-          grim
-        ]
-      }
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "xdg-desktop-portal backend for Hyprland";
-    homepage = "https://github.com/hyprwm/xdg-desktop-portal-hyprland";
-    changelog = "https://github.com/hyprwm/xdg-desktop-portal-hyprland/releases/tag/v${finalAttrs.version}";
-    mainProgram = "hyprland-share-picker";
-    license = lib.licenses.bsd3;
-    teams = [ lib.teams.hyprland ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
new file mode 100644
index 000000000000..1a9f1539a4f6
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  gcc16Stdenv,
+  fetchFromGitHub,
+  cmake,
+  makeWrapper,
+  pkg-config,
+  nix-update-script,
+  aquamarine,
+  cairo,
+  grim,
+  hyprgraphics,
+  hyprland,
+  hyprland-protocols,
+  hyprlang,
+  hyprtoolkit,
+  hyprutils,
+  hyprwayland-scanner,
+  libdrm,
+  libgbm,
+  libuuid,
+  pipewire,
+  sdbus-cpp_2,
+  slurp,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  debug ? false,
+}:
+gcc16Stdenv.mkDerivation (finalAttrs: {
+  pname = "xdg-desktop-portal-hyprland";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "xdg-desktop-portal-hyprland";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uyd3OAvtB2TJ9Y1RooCyLr6dlFUZKDmac5QtMbbPq4c=";
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    pkg-config
+    hyprwayland-scanner
+  ];
+
+  buildInputs = [
+    aquamarine
+    cairo
+    hyprgraphics
+    hyprland-protocols
+    hyprlang
+    hyprtoolkit
+    hyprutils
+    libdrm
+    libgbm
+    libuuid
+    pipewire
+    sdbus-cpp_2
+    wayland
+    wayland-protocols
+    wayland-scanner
+  ];
+
+  cmakeBuildType = if debug then "Debug" else "RelWithDebInfo";
+
+  dontStrip = debug;
+  separateDebugInfo = !debug;
+
+  doCheck = true;
+
+  postInstall = ''
+    wrapProgramShell $out/bin/hyprland-share-picker \
+      --prefix PATH ":" ${lib.makeBinPath [ slurp ]}
+
+    wrapProgramShell $out/libexec/xdg-desktop-portal-hyprland \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          (placeholder "out")
+          grim
+          hyprland
+          slurp
+        ]
+      }
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "xdg-desktop-portal backend for Hyprland";
+    homepage = "https://github.com/hyprwm/xdg-desktop-portal-hyprland";
+    changelog = "https://github.com/hyprwm/xdg-desktop-portal-hyprland/releases/tag/v${finalAttrs.version}";
+    mainProgram = "hyprland-share-picker";
+    license = lib.licenses.bsd3;
+    teams = [ lib.teams.hyprland ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 208af0a788d0..180ff72792f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9195,18 +9195,6 @@ with pkgs;
     gbmSupport = true;
   };
 
-  xdg-desktop-portal-hyprland =
-    callPackage ../applications/window-managers/hyprwm/xdg-desktop-portal-hyprland
-      {
-        stdenv = gcc16Stdenv;
-        inherit (qt6)
-          qtbase
-          qttools
-          qtwayland
-          wrapQtAppsHook
-          ;
-      };
-
   xpdf = qt6.callPackage ../applications/misc/xpdf { };
 
   xmobar = haskellPackages.xmobar.bin;
