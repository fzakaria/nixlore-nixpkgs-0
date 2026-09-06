From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] omnissa-horizon-client: 2605 -> 2606
Date: Sun, 06 Sep 2026 00:38:17 +0000
Message-ID: <560367.patch.9eb66d21be42@nixpkgs.nixlore.dev>
In-Reply-To: <560367@nixpkgs.nixlore.dev>
References: <560367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560367/commits/9eb66d21be42b44bff007c84095e508c7fd00b94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to the latest version
- Add some previously-missing libraries (some are now required to even
  connect properly)
- Remove the now-obsolete libxml2 (the package ships its own)

Signed-off-by: Manuel Hutter <manuel@hutter.io>
(cherry picked from commit 803e919a0e230d0661234e56b83acb832584007b)
---
 .../om/omnissa-horizon-client/package.nix     | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index bcc6acb420eb..bee428334191 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -12,7 +12,7 @@
   configText ? "",
 }:
 let
-  version = "2605";
+  version = "2606";
 
   sysArch =
     if stdenv.hostPlatform.system == "x86_64-linux" then
@@ -39,8 +39,8 @@ let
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
@@ -86,10 +86,14 @@ let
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
@@ -97,13 +101,11 @@ let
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
@@ -113,8 +115,12 @@ let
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
