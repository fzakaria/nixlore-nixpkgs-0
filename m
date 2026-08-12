From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] gst_all_1.gst-plugins-bad: add vulkan support
Date: Wed, 12 Aug 2026 11:53:54 +0000
Message-ID: <551844.patch.f9f713b1e31a@nixpkgs.nixlore.dev>
In-Reply-To: <551844@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844/commits/f9f713b1e31a8d472411440edc0e34d420e44937
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robin Voetter <robin@streamhpc.com>
---
 .../libraries/gstreamer/bad/default.nix       | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 814f71ad3cff..d1a23219c23b 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -113,6 +113,11 @@
   gst-plugins-bad,
   apple-sdk_gstreamer,
   libexif,
+  vulkanSupport ? stdenv.hostPlatform.isLinux,
+  vulkan-headers,
+  vulkan-loader,
+  glslang,
+  libxkbcommon,
 }:
 
 let
@@ -155,6 +160,10 @@ stdenv.mkDerivation (finalAttrs: {
     gstreamer # for gst-tester-1.0
     gobject-introspection
   ]
+  ++ lib.optionals vulkanSupport [
+    # alternative: shaderc
+    glslang
+  ]
   ++ lib.optionals enableDocumentation [
     hotdoc
   ]
@@ -209,6 +218,11 @@ stdenv.mkDerivation (finalAttrs: {
     wildmidi
     svt-av1
   ]
+  ++ lib.optionals vulkanSupport [
+    vulkan-headers
+    vulkan-loader
+    libxkbcommon
+  ]
   ++ lib.optionals opencvSupport [
     opencv4
   ]
@@ -323,7 +337,7 @@ stdenv.mkDerivation (finalAttrs: {
     teletext = false;
     tinyalsa = false;
     voamrwbenc = false;
-    vulkan = false; # Linux-only, and we haven't figured out yet which of the vulkan nixpkgs it needs
+    vulkan = vulkanSupport;
     wasapi = false; # not packaged in nixpkgs as of writing / no Windows support
     wasapi2 = false; # not packaged in nixpkgs as of writing / no Windows support
     wpe = false; # required `wpe-webkit` library not packaged in nixpkgs as of writing
@@ -415,7 +429,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs \
-      scripts/extract-release-date-from-doap-file.py
+      scripts/extract-release-date-from-doap-file.py \
+      ext/vulkan/shaders/bin2array.py
   '';
 
   # This package has some `_("string literal")` string formats
