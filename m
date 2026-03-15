From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vulkan-caps-viewer: move to pkgs/by-name
Date: Sun, 15 Mar 2026 15:13:50 +0000
Message-ID: <500097.patch.0d47c576e289@nixpkgs.nixlore.dev>
In-Reply-To: <500097@nixpkgs.nixlore.dev>
References: <500097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500097/commits/0d47c576e2897cb37f8aa75d451357331dae4c04
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/vu/vulkan-caps-viewer/package.nix | 69 +++++++++++++++++++
 .../graphics/vulkan-caps-viewer/default.nix   | 69 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 70 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/vu/vulkan-caps-viewer/package.nix
 delete mode 100644 pkgs/tools/graphics/vulkan-caps-viewer/default.nix

diff --git a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
new file mode 100644
index 000000000000..bfaf01b1620e
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qmake,
+  vulkan-loader,
+  wayland,
+  wrapQtAppsHook,
+  x11Support ? !stdenv.hostPlatform.isDarwin,
+  qtx11extras,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vulkan-caps-viewer";
+  version = "4.03";
+
+  src = fetchFromGitHub {
+    owner = "SaschaWillems";
+    repo = "VulkanCapsViewer";
+    rev = version;
+    hash = "sha256-LaZdQ5w7QYaD3Nxl9ML30kGws8Yyr3c0jzO3ElUvJ/I=";
+    # Note: this derivation strictly requires vulkan-header to be the same it was developed against.
+    # To help us, they've put it in a git-submodule.
+    # The result will work with any vulkan-loader version.
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    vulkan-loader
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform wayland) [ wayland ]
+  ++ lib.lists.optionals x11Support [ qtx11extras ];
+
+  patchPhase = ''
+    substituteInPlace vulkanCapsViewer.pro \
+      --replace-fail '/usr/' "/" \
+      --replace-fail '$(VULKAN_SDK)/lib/libvulkan.dylib' '${lib.getLib vulkan-loader}/lib/libvulkan.dylib'
+  '';
+
+  qmakeFlags = [
+    "CONFIG+=release"
+  ];
+
+  installFlags = [ "INSTALL_ROOT=$(out)" ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    cp -r vulkanCapsViewer.app "$out/Applications"
+  '';
+
+  meta = {
+    mainProgram = "vulkanCapsViewer";
+    description = "Vulkan hardware capability viewer";
+    longDescription = ''
+      Client application to display hardware implementation details for GPUs supporting the Vulkan API by Khronos.
+      The hardware reports can be submitted to a public online database that allows comparing different devices, browsing available features, extensions, formats, etc.
+    '';
+    homepage = "https://vulkan.gpuinfo.org/";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ pedrohlc ];
+    changelog = "https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/${version}";
+  };
+}
diff --git a/pkgs/tools/graphics/vulkan-caps-viewer/default.nix b/pkgs/tools/graphics/vulkan-caps-viewer/default.nix
deleted file mode 100644
index bfaf01b1620e..000000000000
--- a/pkgs/tools/graphics/vulkan-caps-viewer/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  vulkan-loader,
-  wayland,
-  wrapQtAppsHook,
-  x11Support ? !stdenv.hostPlatform.isDarwin,
-  qtx11extras,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vulkan-caps-viewer";
-  version = "4.03";
-
-  src = fetchFromGitHub {
-    owner = "SaschaWillems";
-    repo = "VulkanCapsViewer";
-    rev = version;
-    hash = "sha256-LaZdQ5w7QYaD3Nxl9ML30kGws8Yyr3c0jzO3ElUvJ/I=";
-    # Note: this derivation strictly requires vulkan-header to be the same it was developed against.
-    # To help us, they've put it in a git-submodule.
-    # The result will work with any vulkan-loader version.
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    vulkan-loader
-  ]
-  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform wayland) [ wayland ]
-  ++ lib.lists.optionals x11Support [ qtx11extras ];
-
-  patchPhase = ''
-    substituteInPlace vulkanCapsViewer.pro \
-      --replace-fail '/usr/' "/" \
-      --replace-fail '$(VULKAN_SDK)/lib/libvulkan.dylib' '${lib.getLib vulkan-loader}/lib/libvulkan.dylib'
-  '';
-
-  qmakeFlags = [
-    "CONFIG+=release"
-  ];
-
-  installFlags = [ "INSTALL_ROOT=$(out)" ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p "$out/Applications"
-    cp -r vulkanCapsViewer.app "$out/Applications"
-  '';
-
-  meta = {
-    mainProgram = "vulkanCapsViewer";
-    description = "Vulkan hardware capability viewer";
-    longDescription = ''
-      Client application to display hardware implementation details for GPUs supporting the Vulkan API by Khronos.
-      The hardware reports can be submitted to a public online database that allows comparing different devices, browsing available features, extensions, formats, etc.
-    '';
-    homepage = "https://vulkan.gpuinfo.org/";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ pedrohlc ];
-    changelog = "https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/${version}";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2809581a6165..f68219ba2428 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7629,7 +7629,7 @@ with pkgs;
 
   vtkWithQt6 = vtk.override { withQt6 = true; };
 
-  vulkan-caps-viewer = libsForQt5.callPackage ../tools/graphics/vulkan-caps-viewer { };
+  vulkan-caps-viewer = libsForQt5.callPackage ../by-name/vu/vulkan-caps-viewer/package.nix { };
 
   wayland = callPackage ../development/libraries/wayland { };
   wayland-scanner = callPackage ../development/libraries/wayland/scanner.nix { };
