From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-tools: Fix build of vkcube
Date: Thu, 31 Jul 2025 00:44:01 +0000
Message-ID: <429720.patch.99260d551025@nixpkgs.nixlore.dev>
In-Reply-To: <429720@nixpkgs.nixlore.dev>
References: <429720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429720/commits/99260d551025f739975b7307358588b9f4bfa368
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-tools/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 3b37dea8f772..313d33c48aa2 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -20,6 +20,7 @@
   wayland-protocols,
   wayland-scanner,
   moltenvk,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -33,7 +34,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-47RVuhK9NDtOazG4awTjwbZSnG+thGw6GpyKmcCgWpQ=";
   };
 
-  patches = [ ./wayland-scanner.patch ];
+  patches = [
+    ./wayland-scanner.patch
+    # Fixes build of vkcube
+    (fetchpatch {
+      name = "remove-pkg-config-lib-names.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/KhronosGroup/Vulkan-Tools/pull/1134.patch";
+      hash = "sha256-MX9jaxs3KK2stWwotGkZLS1WCUg0XUGJPyi440ltlCg=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -70,9 +79,6 @@ stdenv.mkDerivation rec {
   env.PKG_CONFIG_WAYLAND_SCANNER_WAYLAND_SCANNER = lib.getExe buildPackages.wayland-scanner;
 
   cmakeFlags = [
-    # Temporarily disabled, see https://github.com/KhronosGroup/Vulkan-Tools/issues/1130
-    # FIXME: remove when fixed upstream
-    "-DBUILD_CUBE=OFF"
     # Don't build the mock ICD as it may get used instead of other drivers, if installed
     "-DBUILD_ICD=OFF"
     # vulkaninfo loads libvulkan using dlopen, so we have to add it manually to RPATH
