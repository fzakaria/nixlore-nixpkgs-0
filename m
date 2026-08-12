From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gst_all_1.gst-plugins-bad: add onnx support
Date: Wed, 12 Aug 2026 11:53:55 +0000
Message-ID: <551844.patch.eb02000c3232@nixpkgs.nixlore.dev>
In-Reply-To: <551844@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844/commits/eb02000c3232589b75e2f4e3ad44167aff0fbe8f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index d1a23219c23b..e11b97e1e3e9 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -118,6 +118,9 @@
   vulkan-loader,
   glslang,
   libxkbcommon,
+  # disabled by default for now to reduce closure size
+  onnxSupport ? false,
+  onnxruntime,
 }:
 
 let
@@ -218,6 +221,9 @@ stdenv.mkDerivation (finalAttrs: {
     wildmidi
     svt-av1
   ]
+  ++ lib.optionals onnxSupport [
+    onnxruntime
+  ]
   ++ lib.optionals vulkanSupport [
     vulkan-headers
     vulkan-loader
@@ -343,7 +349,7 @@ stdenv.mkDerivation (finalAttrs: {
     wpe = false; # required `wpe-webkit` library not packaged in nixpkgs as of writing
     wpe2 = false;
     gs = false; # depends on `google-cloud-cpp`
-    onnx = false;
+    onnx = onnxSupport;
     openaptx = true; # since gstreamer-1.20.1 `libfreeaptx` is supported for circumventing the dubious license conflict with `libopenaptx`
     opencv = opencvSupport; # Reduces rebuild size when `config.cudaSupport = true`
     aja = ajaSupport;
