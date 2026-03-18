From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3: Use dlopen ELF notes
Date: Wed, 18 Mar 2026 06:16:33 +0000
Message-ID: <500935.patch.9190e93cc4b7@nixpkgs.nixlore.dev>
In-Reply-To: <500935@nixpkgs.nixlore.dev>
References: <500935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500935/commits/9190e93cc4b717e4c420d30970e6bb68a8e48994
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the same trick we do in systemd to satisfy dlopen dependencies
automatically. This way we don't have to do things like patch in
libraries' full paths, and it works for all dependencies in
`buildInputs` instead of just the ones we rememebered to check. For
instance, we're now picking up the dependencies necessary for it to
`dlopen` `libudev` and `libdbus-1`, which are both recommended
dependencies.

```
$ readelf -n libSDL3.so.0.4.0

Displaying notes found in: .note.gnu.property
  Owner                Data size        Description
  GNU                  0x00000020       NT_GNU_PROPERTY_TYPE_0
      Properties: x86 feature used: x86, MMX, XMM, YMM
        x86 ISA used: x86-64-baseline, x86-64-v2, x86-64-v3

Displaying notes found in: .note.dlopen
  Owner                Data size        Description
  FDO                  0x00000077       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"egl-ogl-es","description":"Support for OpenGL ES","priority":"suggested","soname":["libGLESv1_CM.so.1"]}]
  FDO                  0x00000076       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"egl-es-pvr","description":"Support for EGL ES PVR","priority":"suggested","soname":["libGLES_CM.so.1"]}]
  FDO                  0x0000006f       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"egl-es2","description":"Support for EGL ES2","priority":"suggested","soname":["libGLESv2.so.2"]}]
  FDO                  0x00000068       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"egl-egl","description":"Support for EGL","priority":"suggested","soname":["libEGL.so.1"]}]
  FDO                  0x0000007e       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"egl-opengl","description":"Support for OpenGL","priority":"suggested","soname":["libGL.so.1","libOpenGL.so.0"]}]
  FDO                  0x00000079       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"x11-vulkan","description":"Support for vulkan on X11","priority":"suggested","soname":["libX11-xcb.so.1"]}]
  FDO                  0x00000078       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"x11-vulkan","description":"Support for vulkan on X11","priority":"suggested","soname":["libvulkan.so.1"]}]
  FDO                  0x0000007e       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"kmsdrm-vulkan","description":"Support for Vulkan on KMSDRM","priority":"suggested","soname":["libvulkan.so.1"]}]
  FDO                  0x00000088       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"wayland-vulkan","description":"Support for Vulkan on wayland backend","priority":"suggested","soname":["libvulkan.so.1"]}]
  FDO                  0x00000078       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"core-libdbus","description":"Support for D-Bus IPC","priority":"recommended","soname":["libdbus-1.so.3"]}]
  FDO                  0x000000a0       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"events-udev","description":"Support for events through libudev","priority":"recommended","soname":["libudev.so.1","libudev.so.1","libudev.so.0"]}]
  FDO                  0x00000081       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"storage-steam","description":"Support for Steam user storage","priority":"suggested","soname":["libsteam_api.so"]}]
  FDO                  0x00000081       FDO_DLOPEN_METADATA
    Dlopen Metadata: [{"feature":"offscreen-vulkan","description":"Support for offscreen Vulkan","priority":"suggested","soname":["libvulkan.so.1"]}]
```
---
 pkgs/by-name/sd/sdl3/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index b61ee3d47ba2..f72e1c4f211e 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -6,6 +6,7 @@
   cmake,
   dbus,
   fetchFromGitHub,
+  autoPatchelfHook,
   ibusMinimal,
   installShellFiles,
   libGL,
@@ -97,20 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail '"zenity"' '"${lib.getExe zenity}"'
       substituteInPlace src/dialog/unix/SDL_zenitydialog.c \
         --replace-fail '"zenity"' '"${lib.getExe zenity}"'
-    ''
-    # https://github.com/libsdl-org/SDL/issues/14805
-    + lib.optionalString vulkanSupport ''
-      substituteInPlace src/video/x11/SDL_x11vulkan.c \
-                        src/video/wayland/SDL_waylandvulkan.c \
-                        src/video/offscreen/SDL_offscreenvulkan.c \
-                        src/video/kmsdrm/SDL_kmsdrmvulkan.c \
-                        src/video/vivante/SDL_vivantevulkan.c \
-                        src/video/android/SDL_androidvulkan.c \
-        --replace-fail 'libvulkan.so' '${lib.getLib vulkan-loader}/lib/libvulkan.so'
-    ''
-    + lib.optionalString x11Support ''
-      substituteInPlace src/video/x11/SDL_x11vulkan.c \
-        --replace-fail 'libX11-xcb.so' '${lib.getLib libx11}/lib/libX11-xcb.so'
     '';
 
   strictDeps = true;
@@ -119,9 +106,16 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     validatePkgConfig
+    autoPatchelfHook
   ]
   ++ lib.optional waylandSupport wayland-scanner;
 
+  autoPatchelfFlags = [ "--keep-libc" ];
+  autoPatchelfIgnoreMissingDeps = [
+    "libGLES_CM.so.1"
+    "libsteam_api.so"
+  ];
+
   buildInputs =
     lib.optionals libusbSupport [
       libusb1
