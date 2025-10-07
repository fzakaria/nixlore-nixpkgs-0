From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] vulkan-tools: bring back the cube
Date: Tue, 07 Oct 2025 17:33:46 +0000
Message-ID: <449577.patch.d5a9b6b70c53@nixpkgs.nixlore.dev>
In-Reply-To: <449577@nixpkgs.nixlore.dev>
References: <449577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449577/commits/d5a9b6b70c53ee2e7ecb236d3273745021964fdf
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Praise the cube.
---
 pkgs/by-name/vu/vulkan-tools/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index ee60fd444174..122e75d0e40b 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -70,9 +70,6 @@ stdenv.mkDerivation rec {
   env.PKG_CONFIG_WAYLAND_SCANNER_WAYLAND_SCANNER = lib.getExe buildPackages.wayland-scanner;
 
   cmakeFlags = [
-    # Temporarily disabled, see https://github.com/KhronosGroup/Vulkan-Tools/issues/1130
-    # FIXME: remove when fixed upstream
-    "-DBUILD_CUBE=OFF"
     # Don't build the mock ICD as it may get used instead of other drivers, if installed
     "-DBUILD_ICD=OFF"
     # vulkaninfo loads libvulkan using dlopen, so we have to add it manually to RPATH
