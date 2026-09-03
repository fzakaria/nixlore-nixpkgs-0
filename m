From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] omnissa-horizon-client: 2605 -> 2606
Date: Thu, 03 Sep 2026 14:56:48 +0000
Message-ID: <559544.patch.803e919a0e23@nixpkgs.nixlore.dev>
In-Reply-To: <559544@nixpkgs.nixlore.dev>
References: <559544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559544/commits/803e919a0e230d0661234e56b83acb832584007b
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to the latest version
- Add some previously-missing libraries (some are now required to even
  connect properly)
- Remove the now-obsolete libxml2 (the package ships its own)

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 .../om/omnissa-horizon-client/package.nix     | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index a29d00151f07..4fb958b06d76 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -14,7 +14,7 @@
   configText ? "",
 }:
 let
-  version = "2605";
+  version = "2606";
 
   sysArch =
     if stdenv.hostPlatform.system == "x86_64-linux" then
@@ -72,8 +72,8 @@ let
     pname = "omnissa-horizon-files";
     inherit version;
     src = fetchurl {
-      url = "https://download3.omnissa.com/software/CART27FQ1_LIN_2603_TARBALL/Omnissa-Horizon-Client-Linux-2603-8.18.0-24120621798.tar.gz";
-      hash = "sha256:acd30479cec91ee693bbd685880fa3834f3678f8dd336511bb9d732f134f71d7";
+      url = "https://download3.omnissa.com/software/CART27FQ2_LIN_2606_TARBALL/Omnissa-Horizon-Client-Linux-2606-8.19.0-32216036411.tar.gz";
+      hash = "sha256-5kpZAPeiY4R3a8WRLLjWLndWXGhqrg7rC4d6EBoC2Ao=";
     };
     nativeBuildInputs = [ makeWrapper ];
     installPhase = ''
@@ -119,10 +119,14 @@ let
           freetype
           gdk-pixbuf
           glib
+          gst_all_1.gst-plugins-base
+          gst_all_1.gstreamer
           gtk2
           gtk3-x11
           harfbuzz
           liberation_ttf
+          libgbm
+          libglvnd
           libjpeg
           libpng
           libpulseaudio
@@ -130,13 +134,11 @@ let
           libudev0-shim
           libuuid
           libv4l
-          pango
-          pcsclite
-          pixman
-          udev
-          omnissaHorizonClientFiles
+          libva
+          libvdpau
           libx11
           libxau
+          libxcb
           libxcursor
           libxext
           libxi
@@ -146,8 +148,12 @@ let
           libxrender
           libxscrnsaver
           libxtst
+          omnissaHorizonClientFiles
+          pango
+          pcsclite
+          pixman
+          udev
           zlib
-          libxml2_13
 
           (writeTextDir "etc/omnissa/config" configText)
         ];
