From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gpu-screen-recorder: 6.1.7 -> 6.2.1
Date: Mon, 30 Nov 2026 03:01:43 +0000
Message-ID: <595338.patch.6b3f829ff0f2@nixpkgs.nixlore.dev>
In-Reply-To: <595338@nixpkgs.nixlore.dev>
References: <595338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595338/commits/6b3f829ff0f2a4f1b189addb0635303b5d9788c8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.dec05eba.com/gpu-screen-recorder/commit/?id=663efa8d52ec9c4914d521be82f67769a456fdc7
---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 5137e01b44e8..593e203ac06d 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder";
-  version = "6.1.7";
+  version = "6.2.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder";
     tag = finalAttrs.version;
-    hash = "sha256-mSOMCzEiD0Ha18gxEZHdQgBb63ptT1pdflSXroGOdhM=";
+    hash = "sha256-W3xBAztDEoOG09oyb8ikDVOdCznVDdVfYhykyi5ayNw=";
   };
 
   postPatch = ''
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Turns off the driver check, the patched ffmpeg negotiates the NVENC API at runtime
-  env.NIX_CFLAGS_COMPILE = "-DGSR_FFMPEG_STATIC";
+  env.NIX_CFLAGS_COMPILE = "-DGSR_FFMPEG_BUNDLED";
 
   mesonBuildType = "release";
   mesonFlags = [
