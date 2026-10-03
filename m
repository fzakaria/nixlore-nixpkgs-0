From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brave{,-origin}: fix libraries Chromium loads at runtime
Date: Sat, 03 Oct 2026 09:01:12 +0000
Message-ID: <569716.patch.f8152b7809e2@nixpkgs.nixlore.dev>
In-Reply-To: <569716@nixpkgs.nixlore.dev>
References: <569716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569716/commits/f8152b7809e2a77ec28617ad82b531eafa8eb7fd
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brave's Chromium dlopens several libraries the package never provided,
and each failure silently disables a feature:

- libpci: ANGLE reads the GPU's PCI vendor and device IDs through it.
  Without it they are 0, VA-API matches no DRM render node, and video
  decoding falls back to the CPU.
- libvulkan: the bundled upstream loader cannot find the ICDs under
  /run/opengl-driver, and Chromium's own Vulkan init and Dawn open
  libvulkan.so.1 by name. With Vulkan enabled, WebGPU ran on SwiftShader.
  Replace the bundled copy, as google-chrome, microsoft-edge and vivaldi
  do, and add vulkan-loader to the search path.
- libspeechd: Web Speech synthesis with --enable-speech-dispatcher
  returned no voices.

On an RX 9070 XT, both variants now report 1002:7550 and use
VaapiVideoDecoder for H.264, WebGPU uses the RADV adapter, and
speech-dispatcher voices are listed.
---
 .../networking/browsers/brave/make-brave.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index 520cbc83999f..a666b3fb090c 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -62,13 +62,16 @@
   nspr,
   nss,
   pango,
+  pciutils,
   pipewire,
   snappy,
+  speechd-minimal,
   udev,
   wayland,
   xdg-utils,
   coreutils,
   libxcb,
+  vulkan-loader,
   zlib,
   # Darwin dependencies
   undmg,
@@ -150,13 +153,16 @@ let
     nspr
     nss
     pango
+    pciutils # ANGLE dlopens libpci to identify GPUs, including for VA-API device selection.
     pipewire
     udev
     wayland
     libxcb
     zlib
     snappy
+    speechd-minimal # Text-to-speech through speech-dispatcher (--enable-speech-dispatcher).
     libkrb5
+    vulkan-loader # Chromium and Dawn dlopen libvulkan.so.1 by name.
     qt6.qtbase
   ]
   ++ optional pulseSupport libpulseaudio
@@ -263,6 +269,11 @@ stdenv.mkDerivation {
           ln -s $out/opt/brave.com/${optName}/product_logo_''${icon}.png $out/share/icons/hicolor/''${icon}x''${icon}/apps/${fileBase}.png
       done
 
+      # ANGLE loads this copy by absolute path; the NixOS-patched loader finds ICDs
+      # under /run/opengl-driver, the bundled one does not.
+      rm $out/opt/brave.com/${optName}/libvulkan.so.1
+      ln -s ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 $out/opt/brave.com/${optName}/libvulkan.so.1
+
       # Replace xdg-settings and xdg-mime
       ln -sf ${xdg-utils}/bin/xdg-settings $out/opt/brave.com/${optName}/xdg-settings
       ln -sf ${xdg-utils}/bin/xdg-mime $out/opt/brave.com/${optName}/xdg-mime
