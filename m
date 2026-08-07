From: "Robin Voetter" <robin@streamhpc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-bad: enable Vulkan support
Date: Fri, 07 Aug 2026 13:31:43 +0000
Message-ID: <550180.patch.6554adef4595@nixpkgs.nixlore.dev>
In-Reply-To: <550180@nixpkgs.nixlore.dev>
References: <550180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550180/commits/6554adef4595fbbbc3441d45c2abc07a98dfbe66
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/bad/default.nix          | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index f470d9e7f161..9b16c53626f2 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -112,6 +112,10 @@
   guiSupport ? false,
   gst-plugins-bad,
   apple-sdk_gstreamer,
+  vulkanSupport ? stdenv.hostPlatform.isLinux,
+  vulkan-headers,
+  vulkan-loader,
+  shaderc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -156,6 +160,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (gst-plugins-base.waylandEnabled && stdenv.hostPlatform.isLinux) [
     wayland-scanner
+  ]
+  ++ lib.optionals vulkanSupport [
+    shaderc
   ];
 
   buildInputs = [
@@ -275,6 +282,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_gstreamer
+  ]
+  ++ lib.optionals vulkanSupport [
+    vulkan-headers
+    vulkan-loader
   ];
 
   mesonFlags = [
@@ -314,7 +325,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dteletext=disabled" # required `zvbi` library not packaged in nixpkgs as of writing
     "-Dtinyalsa=disabled" # not packaged in nixpkgs as of writing
     "-Dvoamrwbenc=disabled" # required `vo-amrwbenc` library not packaged in nixpkgs as of writing
-    "-Dvulkan=disabled" # Linux-only, and we haven't figured out yet which of the vulkan nixpkgs it needs
     "-Dwasapi=disabled" # not packaged in nixpkgs as of writing / no Windows support
     "-Dwasapi2=disabled" # not packaged in nixpkgs as of writing / no Windows support
     "-Dwpe=disabled" # required `wpe-webkit` library not packaged in nixpkgs as of writing
@@ -333,6 +343,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "ldac" ldacbtSupport)
     (lib.mesonEnable "webrtcdsp" webrtcAudioProcessingSupport)
     (lib.mesonEnable "isac" webrtcAudioProcessingSupport)
+    (lib.mesonEnable "vulkan" vulkanSupport)
   ]
   ++ lib.mapAttrsToList lib.mesonEnable {
     mpeghdec = false; # mpeghdec not packaged
@@ -401,7 +412,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs \
-      scripts/extract-release-date-from-doap-file.py
+      scripts/extract-release-date-from-doap-file.py \
+      ext/vulkan/shaders/bin2array.py
   '';
 
   # This package has some `_("string literal")` string formats
