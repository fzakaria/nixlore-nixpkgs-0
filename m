From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-mic: 2.2.11 -> 2.2.12
Date: Tue, 10 Nov 2026 19:30:04 +0000
Message-ID: <586338.patch.7609ae9b40d8@nixpkgs.nixlore.dev>
In-Reply-To: <586338@nixpkgs.nixlore.dev>
References: <586338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586338/commits/7609ae9b40d8c9b1ef8606f4d797c8a8d2af2b42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6f1fb382bc4d103cd8a0f259efc00d215a55425)
---
 pkgs/by-name/an/android-mic/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-mic/package.nix b/pkgs/by-name/an/android-mic/package.nix
index a336350e3571..a45b9b1d1084 100644
--- a/pkgs/by-name/an/android-mic/package.nix
+++ b/pkgs/by-name/an/android-mic/package.nix
@@ -11,6 +11,7 @@
   alsa-lib,
   libjack2,
   pipewire,
+  aws-lc,
   android-tools,
   versionCheckHook,
   nix-update-script,
@@ -24,13 +25,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "android-mic";
-  version = "2.2.11";
+  version = "2.2.12";
 
   src = fetchFromGitHub {
     owner = "teamclouday";
     repo = "AndroidMic";
     tag = finalAttrs.version;
-    hash = "sha256-gACK6Zh3u7MGyqrCUU7ymV617izVADI194dxc76f1GE=";
+    hash = "sha256-02/UWOMYEPGwifWKZLrdhnaErs3U7e98QQzuKV/LqPs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/RustApp";
@@ -40,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '`git rev-parse --short HEAD`' '"${finalAttrs.version}"'
   '';
 
-  cargoHash = "sha256-mWYxBUl3GgoBEAxThku/eJkLusomIalborG0SneMjjA=";
+  cargoHash = "sha256-sy1JuEt0hIz3B/KppBJLUgbostpRbfCtCm/yv21dJbU=";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,6 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     alsa-lib
     libjack2
     pipewire
+    aws-lc
   ];
 
   env = {
