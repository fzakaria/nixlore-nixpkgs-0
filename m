From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] airwin2rack: remove unneeded dependencies
Date: Wed, 21 Jan 2026 21:14:15 +0000
Message-ID: <482426.patch.8fcbf7b89279@nixpkgs.nixlore.dev>
In-Reply-To: <482426@nixpkgs.nixlore.dev>
References: <482426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482426/commits/8fcbf7b89279e7812a506173d28be3d1eb532b62
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwin2rack/package.nix | 40 +++----------------------
 1 file changed, 4 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 4c378cbd5f45..f7117fee4681 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -9,29 +9,15 @@
   pkg-config,
   alsa-lib,
   xorg,
+  fontconfig,
   freetype,
-  libGLU,
   libjack2,
   juce,
-  webkitgtk_4_1,
-  libsysprof-capture,
-  pcre2,
-  util-linux,
-  libselinux,
-  libsepol,
-  libthai,
-  libxkbcommon,
-  libdatrie,
-  libepoxy,
   libsoup_3,
-  lerc,
-  sqlite,
   libdeflate,
   xz,
   libwebp,
   glib,
-  gtk3-x11,
-  curl,
   vcv-rack,
   jansson,
   glew,
@@ -105,27 +91,11 @@ stdenv.mkDerivation {
     xorg.libXinerama
     xorg.libXrandr
     xorg.libXrender
-    xorg.libXtst
-    xorg.libXdmcp
-    libGLU
+    fontconfig
     libjack2
     freetype
-    webkitgtk_4_1
     glib
-    gtk3-x11
-    curl
-    libsysprof-capture
-    pcre2
-    util-linux
-    libselinux
-    libsepol
-    libthai
-    libxkbcommon
-    libdatrie
-    libepoxy
     libsoup_3
-    lerc
-    sqlite
     libdeflate
     xz # liblzma
     libwebp
@@ -163,7 +133,7 @@ stdenv.mkDerivation {
     ln -s ${clapJuceExtensions} src-juce/clap-juce-extensions
   '';
 
-  preConfigure = lib.optionalString enableVCVRack ''export RACK_DIR=${vcvRackSdk}'';
+  preConfigure = lib.optionalString enableVCVRack "export RACK_DIR=${vcvRackSdk}";
 
   buildPhase = ''
     runHook preBuild
@@ -208,14 +178,12 @@ stdenv.mkDerivation {
       "-lXinerama"
       "-lXrandr"
       "-lXrender"
-      "-lXtst"
-      "-lXdmcp"
     ]
   );
 
   meta = {
     description = "JUCE Plugin Version of Airwindows Consolidated";
-    homepage = "https://airwindows.com/";
+    homepage = "https://github.com/baconpaul/airwin2rack";
     platforms = [ "x86_64-linux" ];
     license =
       with lib.licenses;
