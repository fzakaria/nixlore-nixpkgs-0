From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vlc: 3.0.21 -> 3.0.22
Date: Sat, 20 Dec 2025 10:46:54 +0000
Message-ID: <472668.patch.777c2537ab30@nixpkgs.nixlore.dev>
In-Reply-To: <472668@nixpkgs.nixlore.dev>
References: <472668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472668/commits/777c2537ab30c722347fe8a6601f0a25d6aa2a4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b48eda5990d302b3128089120970323cb8978977)
---
 pkgs/by-name/vl/vlc/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 923215f8394d..d95ae06be8f2 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  a52dec,
   alsa-lib,
   autoreconfHook,
   avahi,
@@ -11,8 +10,7 @@
   faad2,
   fetchFromGitLab,
   fetchpatch,
-  # Please unpin FFmpeg on the next upstream release.
-  ffmpeg_6,
+  ffmpeg_7,
   flac,
   flex,
   fluidsynth,
@@ -45,7 +43,6 @@
   libmatroska,
   libmicrodns,
   libmodplug,
-  libmpeg2,
   libmtp,
   libogg,
   libopus,
@@ -106,14 +103,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
-  version = "3.0.21";
+  version = "3.0.22";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "vlc";
     rev = finalAttrs.version;
-    hash = "sha256-whid+CqDxn9+lkqsL41iU8LTkqLJYVmzl/hh0BUkQJk=";
+    hash = "sha256-EI8w8Nep8Vhgp+5wKOdtbFHiSkURnGqb/AjTfELTq1w=";
   };
 
   depsBuildBuild = optionals waylandSupport [ pkg-config ];
@@ -139,13 +136,12 @@ stdenv.mkDerivation (finalAttrs: {
   # which are not included here for no other reason that nobody has mentioned
   # needing them
   buildInputs = [
-    a52dec
     alsa-lib
     avahi
     cairo
     dbus
     faad2
-    ffmpeg_6
+    ffmpeg_7
     flac
     fluidsynth
     fontconfig
@@ -172,7 +168,6 @@ stdenv.mkDerivation (finalAttrs: {
     libmad
     libmatroska
     libmodplug
-    libmpeg2
     libmtp
     libogg
     libopus
@@ -243,12 +238,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://code.videolan.org/videolan/vlc/uploads/eb1c313d2d499b8a777314f789794f9d/0001-Add-lssl-and-lcrypto-to-liblive555_plugin_la_LIBADD.patch";
       hash = "sha256-qs3gY1ksCZlf931TSZyMuT2JD0sqrmcRCZwL+wVG0U8=";
     })
-    # support VAAPI hardware video decoding with newer ffmpeg
-    # upstream merge request: https://code.videolan.org/videolan/vlc/-/merge_requests/6606 (will be included in the next release)
-    (fetchpatch {
-      url = "https://code.videolan.org/videolan/vlc/-/commit/ba5dc03aecc1d96f81b76838f845ebde7348cf62.diff";
-      hash = "sha256-s6AI9O0V3AKOyw9LbQ9CgjaCi5m5+nLacKNLl5ZLC6Q=";
-    })
     # make the plugins.dat file generation reproducible
     # upstream merge request: https://code.videolan.org/videolan/vlc/-/merge_requests/7149
     ./deterministic-plugin-cache.diff
