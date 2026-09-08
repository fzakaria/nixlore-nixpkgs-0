From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] woof-doom: 15.3.0 -> 16.0.0
Date: Tue, 08 Sep 2026 12:24:16 +0000
Message-ID: <561240.patch.0346761017c8@nixpkgs.nixlore.dev>
In-Reply-To: <561240@nixpkgs.nixlore.dev>
References: <561240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561240/commits/0346761017c81e09f5581a72fc8b4642c6eeb9b2
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woof-doom/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wo/woof-doom/package.nix b/pkgs/by-name/wo/woof-doom/package.nix
index 499f131ad9fe..3ddbec25544f 100644
--- a/pkgs/by-name/wo/woof-doom/package.nix
+++ b/pkgs/by-name/wo/woof-doom/package.nix
@@ -3,14 +3,16 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  SDL2,
-  SDL2_net,
+  pkg-config,
+  sdl3,
   openal,
   libsndfile,
   fluidsynth,
   alsa-lib,
   libxmp,
   libebur128,
+  libspng,
+  miniz,
   python3,
   yyjson,
   discord-rpc,
@@ -20,27 +22,29 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "woof-doom";
-  version = "15.3.0";
+  version = "16.0.0";
 
   src = fetchFromGitHub {
     owner = "fabiangreffrath";
     repo = "woof";
     tag = "woof_${finalAttrs.version}";
-    hash = "sha256-G9exAJivfZnT2eWQhFYT8ZVRUU1QT0VAZF1CDCXmJ04=";
+    hash = "sha256-YiMLaAfMmLBLG5Zhl7hAhHVSWpUFUqH/CR4G3jwCFHk=";
   };
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     python3
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_net
+    sdl3
     fluidsynth
     libsndfile
+    libspng
     libxmp
     libebur128
+    miniz
     openal
     yyjson
   ]
