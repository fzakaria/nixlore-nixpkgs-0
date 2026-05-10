From: "Will Du" <70287641+w1lldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] furmark(x86_64-linux): 2.3.0.0 -> 2.10.2
Date: Sun, 10 May 2026 05:08:07 +0000
Message-ID: <518580.patch.e9637543ac0d@nixpkgs.nixlore.dev>
In-Reply-To: <518580@nixpkgs.nixlore.dev>
References: <518580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518580/commits/e9637543ac0d3c652d86e943b1711a8e8e535e18
X-GitHub-Login: w1lldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

links log files to tmp since the store is read-only
---
 pkgs/by-name/fu/furmark/package.nix | 33 ++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
index 300bc32a693f..2b5ffe8eb5a8 100644
--- a/pkgs/by-name/fu/furmark/package.nix
+++ b/pkgs/by-name/fu/furmark/package.nix
@@ -9,6 +9,7 @@
   libxcrypt-legacy,
   makeDesktopItem,
   makeWrapper,
+  p7zip,
   stdenv,
   testers,
   vulkan-loader,
@@ -18,15 +19,15 @@ let
   description = "OpenGL and Vulkan Benchmark and Stress Test";
 
   versions = {
-    "x86_64-linux" = "2.3.0.0";
+    "x86_64-linux" = "2.10.2";
     "aarch64-linux" = "2.3.0.0";
     "i686-linux" = "2.0.16";
   };
 
   sources = {
     "x86_64-linux" = {
-      url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.x86_64-linux}_linux64.zip";
-      hash = "sha256-9xwnOo8gh6XlX2uTwvEorXsx9FafaeCyCPPPJLJGeuE=";
+      url = "https://gpumagick.com/downloads/files/2025/fm2/2_10_dbc69dd0a08da5ff09169a4fc759ddaa/FurMark_${versions.x86_64-linux}_linux64.7z";
+      hash = "sha256-s9AEj9r7kBhPGPU365HgxS9tEyrm7UjLtoxD21pCrts=";
     };
     "aarch64-linux" = {
       url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.x86_64-linux}_rpi64.zip";
@@ -37,6 +38,10 @@ let
       hash = "sha256-yXd90FgL3WbTga5x0mXT40BonA2NQtqLzRVzn4s4lLc=";
     };
   };
+
+  is7z = stdenv.hostPlatform.system == "x86_64-linux";
+
+  linkLogs = stdenv.hostPlatform.system == "x86_64-linux";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "furmark";
@@ -44,12 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
     versions.${stdenv.hostPlatform.system}
       or (throw "Furmark is not available on ${stdenv.hostPlatform.system}");
 
-  src = fetchzip sources.${stdenv.hostPlatform.system};
+  src = fetchurl sources.${stdenv.hostPlatform.system};
 
   nativeBuildInputs = [
     autoPatchelfHook
     copyDesktopItems
     makeWrapper
+    p7zip
   ];
 
   buildInputs = [
@@ -58,12 +64,29 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [ libxcrypt-legacy ];
 
+  unpackPhase = ''
+    runHook preUnpack
+    7z x $src
+  ''
+  + lib.optionalString is7z ''
+    mv FurMark_linux64/* .
+    rmdir FurMark_linux64
+  ''
+  + ''
+    runHook postUnpack
+  '';
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share/furmark
     cp -rp * $out/share/furmark
-
+  ''
+  + lib.optionalString linkLogs ''
+    ln -sf /tmp/furmark-geexlab.log $out/share/furmark/_geexlab_log.txt
+    ln -sf /tmp/furmark-furmark.log $out/share/furmark/_furmark_log.txt
+  ''
+  + ''
     mkdir -p $out/bin
     for i in $(find $out/share/furmark -maxdepth 1 -type f -executable); do
       ln -s "$i" "$out/bin/$(basename "$i")"
