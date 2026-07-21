From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi-ffmpeg-codecs: use stdenvNoCC and fix path for aarch64
Date: Tue, 21 Jul 2026 11:55:17 +0000
Message-ID: <544196.patch.9573691ca7c9@nixpkgs.nixlore.dev>
In-Reply-To: <544196@nixpkgs.nixlore.dev>
References: <544196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544196/commits/9573691ca7c9dd1291f22c41a85fb09cdcbcb43c
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch from stdenv to stdenvNoCC to avoid pulling in a C toolchain
- Handle different ffmpeg version directories per architecture in
  installPhase, since arm64 and x86_64 snaps may ship different versions
---
 .../vi/vivaldi-ffmpeg-codecs/package.nix      | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
index e6dd2eef3663..78870de1cae5 100644
--- a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
@@ -2,7 +2,7 @@
   fetchurl,
   lib,
   squashfsTools,
-  stdenv,
+  stdenvNoCC,
 }:
 
 # This derivation roughly follows the update-ffmpeg script that ships with the official Vivaldi
@@ -20,22 +20,31 @@ let
     };
   };
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chromium-codecs-ffmpeg-extra";
 
   version = "2026-05-18";
 
-  src = sources."${stdenv.hostPlatform.system}";
+  src = sources."${stdenvNoCC.hostPlatform.system}";
 
-  buildInputs = [ squashfsTools ];
+  nativeBuildInputs = [ squashfsTools ];
 
   unpackPhase = ''
     unsquashfs -dest . $src
   '';
 
-  installPhase = ''
-    install -vD chromium-ffmpeg-git-${finalAttrs.version}/chromium-ffmpeg/libffmpeg.so $out/lib/libffmpeg.so
-  '';
+  # arm64 and x86_64 snaps may ship different ffmpeg versions.
+  installPhase =
+    let
+      ffmpegData =
+        if stdenvNoCC.hostPlatform.system == "x86_64-linux" then
+          "chromium-ffmpeg-git-2026-05-18"
+        else
+          "chromium-ffmpeg-git-2026-03-16";
+    in
+    ''
+      install -vD ${ffmpegData}/chromium-ffmpeg/libffmpeg.so $out/lib/libffmpeg.so
+    '';
 
   passthru = {
     inherit sources;
