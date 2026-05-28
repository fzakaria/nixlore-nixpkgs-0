From: "Aria Locke" <arias@arialocke.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sunshine: change nix fetchers to nixpkg fetchers
Date: Thu, 28 May 2026 08:19:56 +0000
Message-ID: <525140.patch.6c1ef11c8ab1@nixpkgs.nixlore.dev>
In-Reply-To: <525140@nixpkgs.nixlore.dev>
References: <525140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525140/commits/6c1ef11c8ab1fb1717eabc4a09bb89727d0f52a6
X-GitHub-Login: ariariarias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fetchers.chapter.md
---
 pkgs/by-name/su/sunshine/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index f9859cc3c78f..288642a5f2f4 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchzip,
   fetchFromGitHub,
   autoPatchelfHook,
   autoAddDriverRunpath,
@@ -64,9 +65,9 @@ let
   inherit (stdenv.hostPlatform) isDarwin isLinux;
   stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
 
-  build-deps = fetchTarball {
+  build-deps = fetchzip {
     url = "https://github.com/LizardByte/build-deps/releases/download/v2026.516.30821/Linux-x86_64-ffmpeg.tar.gz";
-    sha256 = "VT+4qP2FaizCoIBBbBkzbYw4YOvGhuBUoZxWL0IYVZo=";
+    hash = "sha256-VT+4qP2FaizCoIBBbBkzbYw4YOvGhuBUoZxWL0IYVZo=";
   };
 in
 stdenv'.mkDerivation (finalAttrs: {
@@ -156,7 +157,6 @@ stdenv'.mkDerivation (finalAttrs: {
 
   buildInputs = [
     appstream-glib
-    pipewire
     vulkan-loader
     boost
     curl
@@ -177,6 +177,7 @@ stdenv'.mkDerivation (finalAttrs: {
     libxi
     libdrm
     wayland
+    pipewire
     libffi
     libevdev
     libcap
