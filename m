From: "Masato" <tael43@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjadeo: support darwin
Date: Thu, 12 Mar 2026 09:01:30 +0000
Message-ID: <499190.patch.33d4a99c06cb@nixpkgs.nixlore.dev>
In-Reply-To: <499190@nixpkgs.nixlore.dev>
References: <499190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499190/commits/33d4a99c06cb15478dc2a9656918027fd0f6d2c1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xj/xjadeo/package.nix | 115 ++++++++++++++++++++---------
 1 file changed, 80 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/xj/xjadeo/package.nix b/pkgs/by-name/xj/xjadeo/package.nix
index 828ed719f2ad..40160dee5091 100644
--- a/pkgs/by-name/xj/xjadeo/package.nix
+++ b/pkgs/by-name/xj/xjadeo/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
   stdenv,
+  stdenvNoCC,
   autoreconfHook,
   fetchFromGitHub,
+  fetchurl,
   ffmpeg,
   freetype,
   libGLU,
@@ -14,42 +16,11 @@
   portmidi,
   libxpm,
   libxext,
+  undmg,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xjadeo";
+let
   version = "0.8.15";
-
-  src = fetchFromGitHub {
-    owner = "x42";
-    repo = "xjadeo";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/8CxOPDbtr82XuJwBH+Yta6SJB7bsujOPBGwbxrmjZc=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    ffmpeg
-    libjack2
-    libx11
-    libxext
-    libxpm
-    # The following are recommended in the README, but are seemingly
-    # unnecessary for a successful build. That said, the result of including
-    # these in the build process is possibly required at runtime in some cases,
-    # but I've not the time to test thoroughly for these cases. Should
-    # consider investigating and splitting these into options in the future.
-    freetype
-    libGLU
-    liblo
-    libxv
-    portmidi
-  ];
-
   meta = {
     description = "X Jack Video Monitor";
     longDescription = ''
@@ -60,7 +31,81 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://xjadeo.sourceforge.net";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ mitchmindtree ];
   };
-})
+in
+if stdenv.hostPlatform.isDarwin then
+  stdenvNoCC.mkDerivation {
+    pname = "xjadeo";
+    inherit version;
+
+    src = fetchurl rec {
+      name =
+        if stdenvNoCC.hostPlatform.isAarch64 then "jadeo-arm64-${version}.dmg" else "jadeo-${version}.dmg";
+      url = "mirror://sourceforge/project/xjadeo/xjadeo/v${version}/${name}";
+      hash =
+        if stdenvNoCC.hostPlatform.isAarch64 then
+          "sha256-iS/GjrrCBez7LembngSECGBjYev6Zz7j5Lxf9R0/Dhw="
+        else
+          "sha256-h0utV8Ri5yd+C8M8/7wG6zAkJQLPfmnrYQeHLcvHRgI=";
+    };
+
+    sourceRoot = ".";
+    nativeBuildInputs = [ undmg ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications" "$out/bin"
+      mv Jadeo.app "$out/Applications/"
+      ln -s "$out/Applications/Jadeo.app/Contents/MacOS/Jadeo" "$out/bin/xjadeo"
+      ln -s "$out/Applications/Jadeo.app/Contents/MacOS/xjremote" "$out/bin/xjremote"
+
+      runHook postInstall
+    '';
+
+    meta = meta // {
+      mainProgram = "xjadeo";
+      platforms = lib.platforms.darwin;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  }
+else
+  stdenv.mkDerivation {
+    pname = "xjadeo";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "x42";
+      repo = "xjadeo";
+      tag = "v${version}";
+      hash = "sha256-/8CxOPDbtr82XuJwBH+Yta6SJB7bsujOPBGwbxrmjZc=";
+    };
+
+    nativeBuildInputs = [
+      autoreconfHook
+      pkg-config
+    ];
+
+    buildInputs = [
+      ffmpeg
+      libjack2
+      libx11
+      libxext
+      libxpm
+      # The following are recommended in the README, but are seemingly
+      # unnecessary for a successful build. That said, the result of including
+      # these in the build process is possibly required at runtime in some cases,
+      # but I've not the time to test thoroughly for these cases. Should
+      # consider investigating and splitting these into options in the future.
+      freetype
+      libGLU
+      liblo
+      libxv
+      portmidi
+    ];
+
+    meta = meta // {
+      platforms = lib.platforms.linux;
+    };
+  }
