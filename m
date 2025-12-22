From: "Red_M" <git@red-m.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] monado: add support for building client library only
Date: Mon, 22 Dec 2025 12:06:45 +0000
Message-ID: <473267.patch.7fdedb067740@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267/commits/7fdedb0677409973626c31286e7711353cc4194b
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some use cases builds of the client library for multiple
architectures might be needed. To facilitate this, allow building Monado
as a client library only to save on build resources.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mo/monado/package.nix | 43 +++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 4803acdee4d3..f2a71491b690 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -60,8 +60,14 @@
   # https://gitlab.freedesktop.org/monado/monado/-/blob/master/doc/targets.md#xrt_feature_service-disabled
   serviceSupport ? true,
   tracingSupport ? false,
+  # Only build client libraries to allow applications/games to connect to the
+  # monado IPC socket for VR eg, for 32 bit applications/games on a 64 bit host
+  clientLibOnly ? false,
 }:
-
+assert
+  clientLibOnly
+  ->
+    serviceSupport || throw "monado: serviceSupport must be enabled when building with clientLibOnly";
 stdenv.mkDerivation (finalAttrs: {
   pname = "monado";
   version = "25.1.0";
@@ -131,8 +137,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxrandr
-    onnxruntime
-    opencv4
     openvr
     orc
     pcre2
@@ -147,6 +151,10 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     zstd
   ]
+  ++ lib.optionals (!clientLibOnly) [
+    onnxruntime
+    opencv4
+  ]
   ++ lib.optionals tracingSupport [
     tracy
   ]
@@ -155,16 +163,37 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "XRT_FEATURE_SERVICE" serviceSupport)
+    (lib.cmakeBool "XRT_FEATURE_SERVICE" (serviceSupport && !clientLibOnly))
     (lib.cmakeBool "XRT_HAVE_TRACY" tracingSupport)
     (lib.cmakeBool "XRT_FEATURE_TRACING" tracingSupport)
     (lib.cmakeBool "XRT_OPENXR_INSTALL_ABSOLUTE_RUNTIME_PATH" true)
+  ]
+  ++ lib.optionals clientLibOnly [
+    (lib.cmakeBool "XRT_FEATURE_CLIENT_WITHOUT_SERVICE" true)
+    (lib.cmakeBool "XRT_FEATURE_STEAMVR_PLUGIN" false)
+    (lib.cmakeBool "XRT_HAVE_LIBUVC" false)
+    (lib.cmakeBool "XRT_HAVE_LIBUSB" false)
+    (lib.cmakeBool "XRT_HAVE_JPEG" false)
+    (lib.cmakeBool "XRT_HAVE_HIDAPI" false)
+    (lib.cmakeBool "XRT_HAVE_GST" false)
+    (lib.cmakeBool "XRT_HAVE_BLUETOOTH" false)
+    (lib.cmakeBool "XRT_FEATURE_DEBUG_GUI" false)
+    (lib.cmakeBool "XRT_FEATURE_WINDOW_PEEK" false)
+    (lib.cmakeBool "XRT_FEATURE_SLAM" false)
+    (lib.cmakeBool "XRT_MODULE_MONADO_CLI" false)
+    (lib.cmakeBool "XRT_MODULE_MONADO_GUI" false)
+    (lib.cmakeBool "XRT_MODULE_MERCURY_HANDTRACKING" false)
+    (lib.cmakeBool "XRT_BUILD_SAMPLES" false)
   ];
 
   # Help openxr-loader find this runtime
-  setupHook = writeText "setup-hook" ''
-    export XDG_CONFIG_DIRS=@out@/etc/xdg''${XDG_CONFIG_DIRS:+:''${XDG_CONFIG_DIRS}}
-  '';
+  setupHook =
+    if clientLibOnly then
+      null
+    else
+      writeText "setup-hook" ''
+        export XDG_CONFIG_DIRS=@out@/etc/xdg''${XDG_CONFIG_DIRS:+:''${XDG_CONFIG_DIRS}}
+      '';
 
   passthru = {
     updateScript = nix-update-script { };
