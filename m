From: "Alexander the OK" <34601766+shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-tools: RPATH XCB/X11/wayland for vkcube dlopen
Date: Tue, 17 Nov 2026 21:54:59 +0000
Message-ID: <589648.patch.f1ac43ff609a@nixpkgs.nixlore.dev>
In-Reply-To: <589648@nixpkgs.nixlore.dev>
References: <589648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589648/commits/f1ac43ff609a29122ac6307a39520c3194454374
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vkcube and vkcubepp dlopen libvulkan.so.1, libX11.so.6, libxcb.so.1 and
libwayland-client.so.0 at runtime via the loader stubs in
xlib_loader.h/xcb_loader.h/wayland_loader.h. The derivation's
CMAKE_INSTALL_RPATH only contained vulkan-loader, so the cube could not
find the WSI libraries on non-FHS systems, failing with e.g.
"Cannot load XCB dynamic library. Exiting ...".

Closes #586660.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 pkgs/by-name/vu/vulkan-tools/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 06e820c6250d..3d96cdd5ae8d 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -63,7 +63,12 @@ stdenv.mkDerivation rec {
     moltenvk.dev
   ];
 
-  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
+  libraryPath = lib.strings.makeLibraryPath [
+    vulkan-loader
+    libx11
+    libxcb
+    wayland
+  ];
 
   dontPatchELF = true;
 
