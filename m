From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: 5.4.1 -> 5.6.0
Date: Mon, 22 Jun 2026 16:51:39 +0000
Message-ID: <534312.patch.b8ada0d7b05d@nixpkgs.nixlore.dev>
In-Reply-To: <534312@nixpkgs.nixlore.dev>
References: <534312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312/commits/b8ada0d7b05d90b8784b203519f3499322536cc7
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add potrace as a build input required by the 5.6.0 build.

Add a withAi package parameter defaulting to false, allowing users to opt in to the optional upstream AI subsystem without enabling it in the default build.

Closes #534268

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/by-name/da/darktable/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 822b15d3f2ca..c954ded2f1f6 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  withAi ? false,
 
   # nativeBuildInputs
   cmake,
@@ -34,6 +35,7 @@
   lensfun,
   lerc,
   libaom,
+  libarchive,
   libavif,
   libdatrie,
   libepoxy,
@@ -53,12 +55,14 @@
   libwebp,
   libxml2,
   lua5_4,
+  onnxruntime,
   util-linux,
   openexr,
   openjpeg,
   osm-gps-map,
   pcre2,
   portmidi,
+  potrace,
   pugixml,
   sqlite,
   # Linux only
@@ -81,12 +85,12 @@ let
   pugixml-shared = pugixml.override { shared = true; };
 in
 stdenv.mkDerivation rec {
-  version = "5.4.1";
+  version = "5.6.0";
   pname = "darktable";
 
   src = fetchurl {
     url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
-    hash = "sha256-r9x8iKM4qM0vrDHIRQ0Hbtv3PpVuQwcmDIPrwZX4ReQ=";
+    hash = "sha256-FX1tOEevivyr54lERUeG9zqIbgilBLS9YRTCBl/gBuQ=";
   };
 
   nativeBuildInputs = [
@@ -144,9 +148,14 @@ stdenv.mkDerivation rec {
     osm-gps-map
     pcre2
     portmidi
+    potrace
     pugixml-shared
     sqlite
   ]
+  ++ lib.optionals withAi [
+    libarchive
+    onnxruntime
+  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     colord
@@ -166,6 +175,10 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DBUILD_USERMANUAL=False"
   ]
+  ++ lib.optionals withAi [
+    (lib.cmakeBool "USE_AI" true)
+    (lib.cmakeBool "ONNXRUNTIME_OFFLINE" true)
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-DUSE_COLORD=OFF"
     "-DUSE_KWALLET=OFF"
@@ -179,7 +192,9 @@ stdenv.mkDerivation rec {
     let
       libPathEnvVar = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
       libPathPrefix =
-        "$out/lib/darktable" + lib.optionalString stdenv.hostPlatform.isLinux ":${ocl-icd}/lib";
+        "$out/lib/darktable"
+        + lib.optionalString (withAi && stdenv.hostPlatform.isLinux) ":${lib.getLib onnxruntime}/lib"
+        + lib.optionalString stdenv.hostPlatform.isLinux ":${ocl-icd}/lib";
     in
     ''
       for f in $out/share/darktable/kernels/*.cl; do
