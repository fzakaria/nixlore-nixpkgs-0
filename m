From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monado: use opencv with protobuf_21
Date: Sun, 14 Sep 2025 14:42:51 +0000
Message-ID: <442919.patch.47ceddf63dcf@nixpkgs.nixlore.dev>
In-Reply-To: <442919@nixpkgs.nixlore.dev>
References: <442919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442919/commits/47ceddf63dcf1159d4d38020d1aa7677c20379b3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/439075

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mo/monado/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 1c029e710606..7244b6286cca 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -35,11 +35,13 @@
   libXrandr,
   nix-update-script,
   onnxruntime,
+  opencv4,
   openhmd,
   openvr,
   orc,
   pcre2,
   pkg-config,
+  protobuf_21,
   python3,
   SDL2,
   shaderc,
@@ -62,7 +64,14 @@
   serviceSupport ? true,
   tracingSupport ? false,
 }:
-
+let
+  # For some reason protobuf 32 causes a segfault during startup
+  # Pin to last (known) working version
+  # See https://github.com/NixOS/nixpkgs/issues/439075
+  opencv4' = opencv4.override {
+    protobuf = protobuf_21;
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "monado";
   version = "25.0.0";
@@ -124,8 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libXrandr
     onnxruntime
-    # FIXME: OpenCV support causes a segfault on start. See https://github.com/NixOS/nixpkgs/issues/439075
-    # opencv4
+    opencv4'
     openhmd
     openvr
     orc
