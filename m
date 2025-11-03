From: "MartiniMoe" <martini.moe@cheex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sointu: 0.4.1-unstable-2025-08-13 -> 0.5.0
Date: Mon, 03 Nov 2025 18:53:20 +0000
Message-ID: <458196.patch.ec380bf2fb47@nixpkgs.nixlore.dev>
In-Reply-To: <458196@nixpkgs.nixlore.dev>
References: <458196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458196/commits/ec380bf2fb47b047736adf7c85c9e9090328084f
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sointu/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
index 123dd1f43b53..0d54cdda4cff 100644
--- a/pkgs/by-name/so/sointu/package.nix
+++ b/pkgs/by-name/so/sointu/package.nix
@@ -6,21 +6,22 @@
   nix-update-script,
   alsa-lib,
   libGL,
+  libxcb,
   libxkbcommon,
   vulkan-headers,
   wayland,
   xorg,
 }:
 
-buildGoModule {
+buildGoModule rec {
   pname = "sointu";
-  version = "0.4.1-unstable-2025-08-13";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "vsariola";
     repo = "sointu";
-    rev = "74fea4138fd788eddeb726440c872937de56fd1c";
-    hash = "sha256-kHK35Bt/+ucPCsFE3p72J3jSHzhOK9QKtJPG+3grBvs=";
+    tag = "v${version}";
+    hash = "sha256-xHKD+zArsdQVffwbbSOOdzC6o5sxpez8VLAwIzV5X4E=";
   };
 
   nativeBuildInputs = [
@@ -30,6 +31,7 @@ buildGoModule {
   buildInputs = [
     alsa-lib
     libGL
+    libxcb
     libxkbcommon
     vulkan-headers
     wayland
@@ -47,9 +49,7 @@ buildGoModule {
     "cmd/sointu-play"
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Fork of 4klang that can target 386, amd64 and WebAssembly";
