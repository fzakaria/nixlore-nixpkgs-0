From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dexdump: reduce closure size, extract from zip file, patch ELF binary
Date: Sun, 08 Feb 2026 00:51:55 +0000
Message-ID: <488153.patch.f14edbcd0158@nixpkgs.nixlore.dev>
In-Reply-To: <488153@nixpkgs.nixlore.dev>
References: <488153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488153/commits/f14edbcd015827b6f3d69a447a09c5cc30168a3f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dexdump/package.nix | 35 +++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/de/dexdump/package.nix b/pkgs/by-name/de/dexdump/package.nix
index b738f699295a..ef0666036035 100755
--- a/pkgs/by-name/de/dexdump/package.nix
+++ b/pkgs/by-name/de/dexdump/package.nix
@@ -1,22 +1,39 @@
 {
-  androidenv,
   stdenv,
+  fetchurl,
+  unzip,
+  patchelf,
+  lib,
 }:
-let
-  buildTools = builtins.head androidenv.androidPkgs.build-tools;
-in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "dexdump";
-  version = buildTools.version;
+  version = "36.1";
+
+  src = fetchurl {
+    url = "https://dl.google.com/android/repository/build-tools_r${finalAttrs.version}_linux.zip";
+    hash = "sha256-p7WInkp5/POwl2vvQNQB9CQPse7YkdnZEWnaERHhHXg=";
+  };
 
-  buildCommand = ''
+  nativeBuildInputs = [
+    unzip
+    patchelf
+  ];
+
+  installPhase = ''
     mkdir -p $out/bin
-    ln -s ${buildTools}/libexec/android-sdk/build-tools/${finalAttrs.version}/dexdump \
-    $out/bin/dexdump
+    cp dexdump $out/bin/
+
+    # Patch ELF interpreter and RPATH so the binary runs on NixOS
+    patchelf \
+      --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+      --set-rpath ${stdenv.cc.cc.lib}/lib \
+      $out/bin/dexdump
   '';
 
   meta = {
-    inherit (buildTools.meta) license platforms;
     description = "Dexdump from Android SDK build-tools";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
   };
 })
