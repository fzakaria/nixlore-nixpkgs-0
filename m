From: "kirillrdy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] android-cli: 1.0.15498356 -> 1.1.16717390, +platform:aarch64-linux (#579676)
Date: Tue, 03 Nov 2026 00:14:41 +0000
Message-ID: <582484.patch.3a380b2c4b76@nixpkgs.nixlore.dev>
In-Reply-To: <582484@nixpkgs.nixlore.dev>
References: <582484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582484/commits/3a380b2c4b76303ef5182d9b7f8465dbec908503
X-GitHub-Login: jonasfa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa2e5e3000755ebaf8c574d2c2966477d1d73a6a)
---
 pkgs/by-name/an/android-cli/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index 985e14224784..82e69d3c255c 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -9,15 +9,19 @@
 }:
 
 let
-  version = "1.0.15498356";
+  version = "1.1.16717390";
   platformData = {
     x86_64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_x86_64/android-cli";
-      hash = "sha256-TmwLwLKqnMCxWwtX8m50KflmisfeG3PjZsBs7z9vccU=";
+      hash = "sha256-s07Quu7/oqruJyDYJJG5dYNWluLlaEBEkHi+yIVDZWQ=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://dl.google.com/android/cli/${version}/linux_arm64/android-cli";
+      hash = "sha256-QvH7k3OjmM5ytl+h1z3ctrekGavfRc8KKTtRvqEojqU=";
     };
     aarch64-darwin = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/darwin_arm64/android-cli";
-      hash = "sha256-E3PC0Ivf6MoYRQu56dSD/49LI8DJZhXL27/o6daH0Sg=";
+      hash = "sha256-6cbhn17YFC4ol+C2i0duF2hjPldAqlS/wjR2fMJkAf4=";
     };
   };
 
@@ -39,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
   ];
 
+  buildInputs = lib.optionals (with stdenv.hostPlatform; isLinux && isAarch64) [
+    stdenv.cc.cc.lib
+  ];
+
   dontConfigure = true;
   dontBuild = true;
 
@@ -79,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     teams = with teams; [ android ];
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
       "aarch64-darwin"
     ];
     mainProgram = "android";
