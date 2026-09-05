From: "Tau" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vlc-bin: expose libraries and headers
Date: Sat, 05 Sep 2026 00:45:45 +0000
Message-ID: <560065.patch.9de76ea351f0@nixpkgs.nixlore.dev>
In-Reply-To: <560065@nixpkgs.nixlore.dev>
References: <560065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560065/commits/9de76ea351f07b95658c5387c0c70e940b552416
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc-bin/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vl/vlc-bin/package.nix b/pkgs/by-name/vl/vlc-bin/package.nix
index 5aaf24f97a70..e666b313d135 100644
--- a/pkgs/by-name/vl/vlc-bin/package.nix
+++ b/pkgs/by-name/vl/vlc-bin/package.nix
@@ -2,12 +2,12 @@
   lib,
   fetchurl,
   makeWrapper,
-  stdenv,
+  stdenvNoCC,
   undmg,
   variant ?
-    if (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) then
+    if (stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isAarch64) then
       "arm64"
-    else if (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) then
+    else if (stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isx86_64) then
       "intel64"
     else
       "universal", # not reachable by normal means
@@ -18,7 +18,7 @@ assert builtins.elem variant [
   "intel64"
   "universal"
 ];
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vlc-bin-${variant}";
   version = "3.0.23";
 
@@ -43,13 +43,22 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications $out/bin
+    mkdir -p $out/Applications $out/bin $out/lib
     cp -r "VLC.app" $out/Applications
     makeWrapper "$out/Applications/VLC.app/Contents/MacOS/VLC" "$out/bin/vlc"
+    ln -s "$out/Applications/VLC.app/Contents/MacOS/lib"/* "$out/lib/"
+
+    mkdir -p "$dev"
+    cp -r "VLC.app/Contents/MacOS/include" "$dev"
 
     runHook postInstall
   '';
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = {
     description = "Cross-platform media player and streaming server; precompiled binary for MacOS, repacked from official website";
     homepage = "https://www.videolan.org/vlc/";
