From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-loader: use KosmicKrisp instead of MoltenVK
Date: Sat, 28 Nov 2026 04:20:06 +0000
Message-ID: <594450.patch.3c56ca5bb05e@nixpkgs.nixlore.dev>
In-Reply-To: <594450@nixpkgs.nixlore.dev>
References: <594450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594450/commits/3c56ca5bb05e86a2ce50da5fc4cbc9e24297e771
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-loader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index eccec548310f..2fda53f70c7f 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -8,7 +8,7 @@
   libxcb,
   libxrandr,
   wayland,
-  moltenvk,
+  mesa,
   vulkan-headers,
   addDriverRunpath,
   enableX11 ? stdenv.hostPlatform.isLinux,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_WSI_XCB_SUPPORT" enableX11)
     (lib.cmakeBool "BUILD_WSI_XLIB_SUPPORT" enableX11)
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "-DSYSCONFDIR=${moltenvk}/share"
+  ++ lib.optional stdenv.hostPlatform.isDarwin "-DSYSCONFDIR=${mesa}/share"
   ++ lib.optional stdenv.hostPlatform.isLinux "-DSYSCONFDIR=${addDriverRunpath.driverLink}/share"
   ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-DUSE_GAS=OFF";
 
