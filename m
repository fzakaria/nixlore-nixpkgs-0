From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: add darwin support
Date: Tue, 24 Feb 2026 02:01:05 +0000
Message-ID: <493520.patch.61ccb1bf070a@nixpkgs.nixlore.dev>
In-Reply-To: <493520@nixpkgs.nixlore.dev>
References: <493520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493520/commits/61ccb1bf070a4ebead52df7b9096e158c9fc1ca3
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunshine/package.nix | 32 ++++++++++++++++------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 732652569acb..c1528bc0418a 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -121,6 +121,8 @@ stdenv'.mkDerivation (finalAttrs: {
     pkg-config
     python3
     makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland-scanner
     # Avoid fighting upstream's usage of vendored ffmpeg libraries
     autoPatchelfHook
@@ -133,6 +135,20 @@ stdenv'.mkDerivation (finalAttrs: {
 
   buildInputs = [
     avahi
+    openssl
+    libopus
+    boost
+    curl
+    pcre
+    pcre2
+    libuuid
+    libthai
+    libdatrie
+    libnotify
+    miniupnpc
+    nlohmann_json
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     libevdev
     libpulseaudio
     libx11
@@ -141,23 +157,14 @@ stdenv'.mkDerivation (finalAttrs: {
     libxrandr
     libxtst
     libxi
-    openssl
-    libopus
-    boost
     libdrm
     wayland
     libffi
     libevdev
     libcap
     libdrm
-    curl
-    pcre
-    pcre2
-    libuuid
     libselinux
     libsepol
-    libthai
-    libdatrie
     libxdmcp
     libxkbcommon
     libepoxy
@@ -168,16 +175,13 @@ stdenv'.mkDerivation (finalAttrs: {
     amf-headers
     svt-av1
     libappindicator
-    libnotify
-    miniupnpc
-    nlohmann_json
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cudatoolkit
     cudaPackages.cuda_cudart
   ];
 
-  runtimeDependencies = [
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
     avahi
     libgbm
     libxrandr
@@ -253,6 +257,6 @@ stdenv'.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "sunshine";
     maintainers = with lib.maintainers; [ devusb ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
