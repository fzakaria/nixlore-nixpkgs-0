From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: enable websocket support
Date: Thu, 24 Sep 2026 10:47:43 +0000
Message-ID: <566474.patch.f16c3b48fee9@nixpkgs.nixlore.dev>
In-Reply-To: <566474@nixpkgs.nixlore.dev>
References: <566474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566474/commits/f16c3b48fee9c70f3828650b2698457184b1b348
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream curl enables WebSockets by default, and the feature is no
longer listed in its EXPERIMENTAL.md. Debian, Ubuntu 26.04, Fedora
and Alpine all ship curl with ws/wss enabled, so nixpkgs should do
the same.

libcurl.so grows by roughly 26 KB.

curlMinimal keeps websocketSupport disabled by default.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ch/chiaki-ng/package.nix           | 4 ++--
 pkgs/by-name/cu/curl/package.nix                | 1 +
 pkgs/by-name/cu/curlFull/package.nix            | 1 -
 pkgs/by-name/la/ladybird/package.nix            | 4 ++--
 pkgs/by-name/mc/mcpelauncher-client/package.nix | 6 +-----
 5 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
index 9055a91ae94c..d9b125d66f40 100644
--- a/pkgs/by-name/ch/chiaki-ng/package.nix
+++ b/pkgs/by-name/ch/chiaki-ng/package.nix
@@ -11,7 +11,7 @@
   SDL2,
   libevdev,
   udev,
-  curlFull,
+  curl,
   hidapi,
   json_c,
   fftw,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qtwebengine
     protobuf
     SDL2
-    curlFull
+    curl
     hidapi
     json_c
     fftw
diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
index b7fbccd9b1b4..eab45452bcb3 100644
--- a/pkgs/by-name/cu/curl/package.nix
+++ b/pkgs/by-name/cu/curl/package.nix
@@ -9,6 +9,7 @@ curlMinimal.override (
     http3Support = true;
     idnSupport = true;
     pslSupport = true;
+    websocketSupport = true;
     zstdSupport = true;
   }
   // removeAttrs args [ "curlMinimal" ]
diff --git a/pkgs/by-name/cu/curlFull/package.nix b/pkgs/by-name/cu/curlFull/package.nix
index 2198e13361ac..fc2f28202147 100644
--- a/pkgs/by-name/cu/curlFull/package.nix
+++ b/pkgs/by-name/cu/curlFull/package.nix
@@ -8,7 +8,6 @@ curl.override (
     c-aresSupport = true;
     ldapSupport = true;
     gsaslSupport = true;
-    websocketSupport = true;
   }
   // removeAttrs args [ "curl" ]
 )
diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 513280266d40..a3ebd16352d3 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -12,7 +12,7 @@
   gitMinimal,
   ninja,
   pkg-config,
-  curlFull, # Websocket support
+  curl,
   libavif,
   angle, # libEGL
   brotli,
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    curlFull
+    curl
     brotli
     cpptrace
     fast-float
diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index 9b3e3b66db12..26773f9a7157 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -25,10 +25,6 @@
   sdl3,
 }:
 
-let
-  # Xbox Live multiplayer requires libcurl WebSocket support.
-  curlWithWebsockets = curl.override { websocketSupport = true; };
-in
 # Bionic libc part doesn't compile with GCC
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "mcpelauncher-client";
@@ -78,7 +74,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxi
     libxtst
     libevdev
-    curlWithWebsockets
+    curl
     pulseaudio
     glfw
     sdl3
