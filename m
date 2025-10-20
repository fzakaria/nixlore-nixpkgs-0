From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst-plugins-bad: optionally enable onnx plugin
Date: Mon, 20 Oct 2025 14:33:41 +0000
Message-ID: <453886.patch.a55e01ac1e6b@nixpkgs.nixlore.dev>
In-Reply-To: <453886@nixpkgs.nixlore.dev>
References: <453886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453886/commits/a55e01ac1e6bdf6682260075f8b15d2f892f0e18
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index d0ecc9ffb662..5e6ed2b14355 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -66,6 +66,8 @@
   libsndfile,
   libusb1,
   neon,
+  onnxSupport ? false,
+  onnxruntime,
   openal,
   openexr,
   openh264Support ? lib.meta.availableOn stdenv.hostPlatform openh264,
@@ -226,6 +228,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals microdnsSupport [
     libmicrodns
   ]
+  ++ lib.optionals onnxSupport [
+    onnxruntime
+  ]
   ++ lib.optionals openh264Support [
     openh264
   ]
@@ -320,12 +325,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dwpe=disabled" # required `wpe-webkit` library not packaged in nixpkgs as of writing
     "-Dwpe2=disabled"
     "-Dgs=disabled" # depends on `google-cloud-cpp`
-    "-Donnx=disabled" # depends on `libonnxruntime` not packaged in nixpkgs as of writing
     "-Dopenaptx=enabled" # since gstreamer-1.20.1 `libfreeaptx` is supported for circumventing the dubious license conflict with `libopenaptx`
     "-Dopencv=${if opencvSupport then "enabled" else "disabled"}" # Reduces rebuild size when `config.cudaSupport = true`
     "-Daja=${if ajaSupport then "enabled" else "disabled"}"
     "-Dmicrodns=${if microdnsSupport then "enabled" else "disabled"}"
     "-Dbluez=${if bluezSupport then "enabled" else "disabled"}"
+    (lib.mesonEnable "onnx" onnxSupport)
     (lib.mesonEnable "openh264" openh264Support)
     (lib.mesonEnable "doc" enableDocumentation)
     (lib.mesonEnable "directfb" false)
