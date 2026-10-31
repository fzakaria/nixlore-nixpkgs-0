From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] openttd: fix dependencies
Date: Sat, 31 Oct 2026 03:58:19 +0000
Message-ID: <581254.patch.9a0202034763@nixpkgs.nixlore.dev>
In-Reply-To: <581254@nixpkgs.nixlore.dev>
References: <581254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581254/commits/9a0202034763956c89b7d490c2479289c88bdf93
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 35 ++++++++---------------------
 1 file changed, 9 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 2d72d23371f7..f2f70d74dd74 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -4,32 +4,25 @@
   fetchFromGitHub,
   SDL2,
   _experimental-update-script-combinators,
-  alsa-lib,
   buildPackages,
   cmake,
   curl,
-  expat,
-  flac,
   fluidsynth,
   fontconfig,
   freetype,
-  glib,
   harfbuzz,
   icu,
-  libjack2,
-  libmpg123,
+  libGL,
   libogg,
   libopus,
   libpng,
-  libsndfile,
-  libvorbis,
+  lzo,
   nix-update-script,
   openttd-opengfx,
   openttd-openmsx,
   openttd-opensfx,
-  pcre2,
+  opusfile,
   pkg-config,
-  pulseaudio,
   soundfont-fluid,
   versionCheckHook,
   xz,
@@ -104,30 +97,20 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     curl
-    expat
     fontconfig
     freetype
-    glib
     harfbuzz
     icu
+    libGL
+    libogg
+    libopus
     libpng
-    pcre2
+    lzo
+    opusfile
     xz
     zlib
   ]
-  ++ lib.optionals withFluidSynth [
-    alsa-lib
-    flac
-    fluidsynth
-    libjack2
-    libmpg123
-    libogg
-    libopus
-    libsndfile
-    libvorbis
-    pulseaudio
-    soundfont-fluid
-  ];
+  ++ lib.optional withFluidSynth fluidsynth;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
