From: "Mira Chacku Purakal" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmium: add missing libs libva -> hardware encoding for screen sharing pipewire -> audio capture libnotify -> notifications alsa/pulse -> expose audio devices for selector
Date: Tue, 04 Aug 2026 10:23:09 +0000
Message-ID: <549091.patch.06addeede4b1@nixpkgs.nixlore.dev>
In-Reply-To: <549091@nixpkgs.nixlore.dev>
References: <549091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549091/commits/06addeede4b11181c521eff51e1dfebe89916ff4
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index 4a1ec4f33ba9..9025debbd993 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -19,12 +19,14 @@
   libxrandr,
   libxkbcommon,
   libgbm,
+  libva,
   nss,
   nspr,
+  pipewire,
   gtk3,
   libnotify,
   libpulseaudio,
-  writeShellApplication,
+  alsa-lib,
 }:
 
 stdenv.mkDerivation rec {
@@ -75,7 +77,16 @@ stdenv.mkDerivation rec {
     wrapProgramShell $out/opt/osmium \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libGL
+          libva
+          libnotify
+          pipewire
+          alsa-lib
+          libpulseaudio
+        ]
+      }
 
     for size in 16x16 32x32 48x48 64x64 128x128 256x256 512x512
     do
