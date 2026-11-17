From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-bad: add `fdkAacSupport` flag
Date: Tue, 17 Nov 2026 23:48:29 +0000
Message-ID: <589690.patch.c4682bf38bbe@nixpkgs.nixlore.dev>
In-Reply-To: <589690@nixpkgs.nixlore.dev>
References: <589690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589690/commits/c4682bf38bbebcd70bc7ecb63594343c31c5f9c1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `fdkAacSupport`, allowing to skip `fdk_aac`, which has patent restrictions.

Assisted-by: Claude:claude-fable-5-2

Signed-off-by: cinereal <cinereal@riseup.net>
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index e32271792aa2..c76845f94736 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -16,6 +16,7 @@
   wayland-scanner,
   enableZbar ? false,
   faacSupport ? false,
+  fdkAacSupport ? true,
   faac,
   opencvSupport ? false,
   opencv4,
@@ -172,7 +173,6 @@ stdenv.mkDerivation (finalAttrs: {
     libopus
     librsvg
     curl.dev
-    fdk_aac
     gsm
     libaom
     libdc1394
@@ -214,6 +214,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals faacSupport [
     faac
   ]
+  ++ lib.optionals fdkAacSupport [
+    fdk_aac
+  ]
   ++ lib.optionals enableGplPlugins [
     libmpeg2
     mjpegtools
@@ -290,6 +293,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Ddts=disabled" # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"
     "-Dzbar=${if enableZbar then "enabled" else "disabled"}"
     "-Dfaac=${if faacSupport then "enabled" else "disabled"}"
+    "-Dfdkaac=${if fdkAacSupport then "enabled" else "disabled"}"
     "-Diqa=disabled" # required `dssim` library not packaging in nixpkgs as of writing, also this is AGPL so update license when adding support
     "-Dlcevcencoder=disabled" # not packaged in nixpkgs as of writing
     "-Dmagicleap=disabled" # required `ml_audio` library not packaged in nixpkgs as of writing
