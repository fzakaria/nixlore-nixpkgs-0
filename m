From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-hdr-layer-kwin6: drop
Date: Tue, 03 Mar 2026 19:19:34 +0000
Message-ID: <496305.patch.9c4edbc0f2d4@nixpkgs.nixlore.dev>
In-Reply-To: <496305@nixpkgs.nixlore.dev>
References: <496305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496305/commits/9c4edbc0f2d424e9bb7842179d75d611c948318a
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA added the `VK_EXT_swapchain_colorspace` and `VK_EXT_hdr_metadata`
Vulkan extensions in their 595 driver, and Mesa has already supported these
extensions since version 25.1. Therefore, this layer is no longer needed.

See: https://forums.developer.nvidia.com/t/vulkan-extensions-needed-for-hdr-is-missing/334268/16
---
 .../vu/vulkan-hdr-layer-kwin6/package.nix     | 57 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix

diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
deleted file mode 100644
index 101a154193e6..000000000000
--- a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  libx11,
-  meson,
-  ninja,
-  pkg-config,
-  unstableGitUpdater,
-  vulkan-headers,
-  vulkan-loader,
-  wayland-scanner,
-  wayland,
-}:
-
-stdenv.mkDerivation {
-  pname = "vulkan-hdr-layer-kwin6";
-  version = "0-unstable-2026-03-25";
-
-  depsBuildBuild = [ pkg-config ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    cmake
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    vulkan-headers
-    vulkan-loader
-    libx11
-    wayland
-  ];
-
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "Zamundaaa";
-    repo = "VK_hdr_layer";
-    rev = "57b26b8927b133566be13a7702f74a62109bad15";
-    hash = "sha256-E1j3s6Ie8jLY5CFaNoOs/ffbUGloK0ZUC5vLwjwsrZw=";
-    fetchSubmodules = true;
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Vulkan Wayland HDR WSI Layer (Xaver Hugl's fork for KWin 6)";
-    homepage = "https://github.com/Zamundaaa/VK_hdr_layer";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ d4rk ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b35874eec9ab..d35b45dc95fd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2036,6 +2036,7 @@ mapAliases {
   vtk_9_egl = warnAlias "'vtk_9_5' now build with egl support by default, so `vtk_9_egl` is deprecated, consider using 'vtk_9_5' instead." vtk_9_5; # Added 2025-07-18
   vtk_9_withQt5 = throw "'vtk_9_withQt5' has been removed, Consider using 'vtkWithQt6' instead."; # Added 2025-07-18
   vtkWithQt5 = throw "'vtkWithQt5' has been removed. Consider using 'vtkWithQt6' instead."; # Added 2025-09-06
+  vulkan-hdr-layer-kwin6 = throw "'vulkan-hdr-layer-kwin6' was removed as it is unnecessary since Mesa 25.1 and NVIDIA 595."; # Added 2026-03-25
   vwm = throw "'vwm' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
   w_scan = throw "'w_scan' has been removed due to lack of upstream maintenance"; # Added 2025-08-29
   waitron = throw "'waitron' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
