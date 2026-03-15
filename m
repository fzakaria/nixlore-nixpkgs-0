From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vulkan-caps-viewer: 4.03 -> 4.11
Date: Sun, 15 Mar 2026 15:13:52 +0000
Message-ID: <500097.patch.4d46e81cfc84@nixpkgs.nixlore.dev>
In-Reply-To: <500097@nixpkgs.nixlore.dev>
References: <500097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500097/commits/4d46e81cfc84660b493254f2437075d8afbbd7e1
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/4.11
- https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/4.10
---
 .../Fix-darwin-metal-layer.patch              | 17 +++++
 .../by-name/vu/vulkan-caps-viewer/package.nix | 63 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/vu/vulkan-caps-viewer/Fix-darwin-metal-layer.patch

diff --git a/pkgs/by-name/vu/vulkan-caps-viewer/Fix-darwin-metal-layer.patch b/pkgs/by-name/vu/vulkan-caps-viewer/Fix-darwin-metal-layer.patch
new file mode 100644
index 000000000000..fd59563a9b08
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-caps-viewer/Fix-darwin-metal-layer.patch
@@ -0,0 +1,17 @@
+diff --git a/appleutils.mm b/appleutils.mm
+index 52058b5..afc568f 100644
+--- a/appleutils.mm
++++ b/appleutils.mm
+@@ -45,7 +45,11 @@ extern "C" void *makeViewMetalCompatible(void* handle)
+     NSView* view = (__bridge NSView*)handle;
+     assert([view isKindOfClass:[NSView class]]);
+ 
+-    void *pLayer = (__bridge void *)view.layer;
++    // In Qt 6.10+, the window has an intermediate QContainerLayer in which
++    // the actual Metal CALayer is nested.
++    // https://github.com/qt/qtbase/commit/0bdbf4688e4265a1ddf42efbe4c780770809d365
++    id containerLayer = view.layer;
++    void *pLayer = (__bridge void*)[containerLayer contentLayer];
+     return pLayer;
+ #endif
+ }
diff --git a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
index 9629882c0b16..343bac772af3 100644
--- a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
+++ b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
@@ -2,48 +2,73 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  qmake,
+  qt6,
   vulkan-loader,
   wayland,
-  wrapQtAppsHook,
+  xcbuild,
+
+  waylandSupport ? lib.meta.availableOn stdenv.hostPlatform wayland,
   x11Support ? !stdenv.hostPlatform.isDarwin,
-  qtx11extras,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-caps-viewer";
-  version = "4.03";
+  version = "4.11";
 
   src = fetchFromGitHub {
     owner = "SaschaWillems";
     repo = "VulkanCapsViewer";
-    rev = version;
-    hash = "sha256-LaZdQ5w7QYaD3Nxl9ML30kGws8Yyr3c0jzO3ElUvJ/I=";
+    tag = finalAttrs.version;
+    hash = "sha256-Vc4zK1Kurirp+xK7A2D3CC4veJSghE9mS7YzRA3CnHM=";
     # Note: this derivation strictly requires vulkan-header to be the same it was developed against.
     # To help us, they've put it in a git-submodule.
     # The result will work with any vulkan-loader version.
     fetchSubmodules = true;
   };
 
+  patches = [
+    # In Qt 6.10+, the path of the Metal layer has changed.
+    # Without this patch, the application fails to launch on darwin.
+    # Upstream PR: https://github.com/SaschaWillems/VulkanCapsViewer/pull/270
+    ./Fix-darwin-metal-layer.patch
+  ];
+
+  postPatch = ''
+    # These paths are appended to the install target, so we strip the /usr/ prefix
+    substituteInPlace vulkanCapsViewer.pro \
+      --replace-fail '/usr/' '/' \
+      --replace-fail '$(VULKAN_SDK)/lib/libvulkan.dylib' '${lib.getLib vulkan-loader}/lib/libvulkan.dylib'
+  '';
+
   nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
   ];
 
   buildInputs = [
     vulkan-loader
   ]
-  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform wayland) [ wayland ]
-  ++ lib.lists.optionals x11Support [ qtx11extras ];
-
-  patchPhase = ''
-    substituteInPlace vulkanCapsViewer.pro \
-      --replace-fail '/usr/' "/" \
-      --replace-fail '$(VULKAN_SDK)/lib/libvulkan.dylib' '${lib.getLib vulkan-loader}/lib/libvulkan.dylib'
-  '';
+  ++ lib.optionals waylandSupport [
+    wayland
+  ];
 
   qmakeFlags = [
     "CONFIG+=release"
+  ]
+  # The README incorrectly states that these should not be defined simultaneously.
+  # Enabling both WAYLAND and X11 at the same time doesn't cause any issues
+  # and is actually required to automatically fallback to the X11 surface test
+  # when no Wayland display is available.
+  # These two variables only control the surface presentation tests for the
+  # queue families of a GPU and are not related to how the Qt application is rendered.
+  ++ lib.optionals waylandSupport [
+    "DEFINES+=WAYLAND"
+  ]
+  ++ lib.optionals x11Support [
+    "DEFINES+=X11"
   ];
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
@@ -64,6 +89,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ pedrohlc ];
-    changelog = "https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/${version}";
+    changelog = "https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/${finalAttrs.version}";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f68219ba2428..b71a5d1000c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7629,8 +7629,6 @@ with pkgs;
 
   vtkWithQt6 = vtk.override { withQt6 = true; };
 
-  vulkan-caps-viewer = libsForQt5.callPackage ../by-name/vu/vulkan-caps-viewer/package.nix { };
-
   wayland = callPackage ../development/libraries/wayland { };
   wayland-scanner = callPackage ../development/libraries/wayland/scanner.nix { };
 
