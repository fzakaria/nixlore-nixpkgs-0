From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcpelauncher-{client,ui-qt}: 1.6.4-qt6 -> 1.7.6-qt6
Date: Wed, 08 Jul 2026 09:37:17 +0000
Message-ID: <539526.patch.1e20e6f6f208@nixpkgs.nixlore.dev>
In-Reply-To: <539526@nixpkgs.nixlore.dev>
References: <539526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539526/commits/1e20e6f6f208c3cb2b197556c4451ace793f271a
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable libcurl WebSocket support required by Xbox Live multiplayer.

https://github.com/minecraft-linux/mcpelauncher-manifest/releases/tag/v1.7.6-qt6

Closes #539423

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .../dont_download_glfw_client.patch                    |  2 +-
 pkgs/by-name/mc/mcpelauncher-client/package.nix        | 10 +++++++---
 pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix         |  2 +-
 3 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mc/mcpelauncher-client/dont_download_glfw_client.patch b/pkgs/by-name/mc/mcpelauncher-client/dont_download_glfw_client.patch
index 45ecd910364f..b8ae41900543 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/dont_download_glfw_client.patch
+++ b/pkgs/by-name/mc/mcpelauncher-client/dont_download_glfw_client.patch
@@ -12,7 +12,7 @@ index 5487f32..feeb89f 100644
 -
 -FetchContent_Declare(
 -        glfw3_ext
--        URL "https://github.com/minecraft-linux/glfw/archive/fce9121962bc0a21c39e2d6f8e08bad30c566c72.zip"
+-        URL "https://github.com/minecraft-linux/glfw/archive/446707b4d9558cd2ef3024622bad320728b974c2.zip"
 -)
 -
 -FetchContent_GetProperties(glfw3_ext)
diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index 92eb24715f0b..9b3e3b66db12 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -25,10 +25,14 @@
   sdl3,
 }:
 
+let
+  # Xbox Live multiplayer requires libcurl WebSocket support.
+  curlWithWebsockets = curl.override { websocketSupport = true; };
+in
 # Bionic libc part doesn't compile with GCC
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "mcpelauncher-client";
-  version = "1.6.4-qt6";
+  version = "1.7.6-qt6";
 
   # NOTE: check mcpelauncher-ui-qt when updating
   src = fetchFromGitHub {
@@ -36,7 +40,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     repo = "mcpelauncher-manifest";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-L9QWA50T4bhpFmKodGpu2Y5Vea5HckeKs0OkH3O7lTY=";
+    hash = "sha256-KAHAr1cAkG6B15CTwxRWZWT9IdTcvCSal3jrPe8C4wE=";
   };
 
   patches = [
@@ -74,7 +78,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxi
     libxtst
     libevdev
-    curl
+    curlWithWebsockets
     pulseaudio
     glfw
     sdl3
diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
index 7dd1643e5300..4731dac82c22 100644
--- a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "mcpelauncher-ui-manifest";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-9NeUiiQ595lE6M/tD5G20l5W9PoInSPM2DgRqK92Bsk=";
+    hash = "sha256-Oibi7+LJK7K1a1fFN2SKy4XiA0gSC4u7Wmk0t86SHaw=";
   };
 
   patches = [
