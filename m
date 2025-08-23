From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] arcan: 0.6.3.3 -> 0-unstable-2025-08-22
Date: Sat, 23 Aug 2025 18:59:16 +0000
Message-ID: <436263.patch.5d5bacf335d2@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263/commits/5d5bacf335d2c9b9c4a56568d32a77e755884b4c
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcan/package.nix | 10 ++--------
 pkgs/by-name/ar/arcan/sources.nix | 12 ++++++------
 2 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 6c0b6a8ef9b0..50ff84fe4253 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -13,6 +13,7 @@
   harfbuzz,
   jbig2dec,
   leptonica,
+  lua5_1,
   libGL,
   libX11,
   libXau,
@@ -62,14 +63,6 @@
 stdenv.mkDerivation (finalAttrs: {
   inherit (sources.letoram-arcan) pname version src;
 
-  patches = [
-    # (encode) remove deprecated use of pts/channel-layout
-    (fetchpatch2 {
-      url = "https://github.com/letoram/arcan/commit/e717c1b5833bdc2dea7dc6f64eeaf39c683ebd26.patch?full_index=1";
-      hash = "sha256-nUmOWfphGtGiLehUa78EJWqTlD7SvqJgl8lnn90vTFU=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     makeWrapper
@@ -88,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
     jbig2dec
     leptonica
+    lua5_1
     libGL
     libX11
     libXau
diff --git a/pkgs/by-name/ar/arcan/sources.nix b/pkgs/by-name/ar/arcan/sources.nix
index fbc7645a1bf2..9e3787468e09 100644
--- a/pkgs/by-name/ar/arcan/sources.nix
+++ b/pkgs/by-name/ar/arcan/sources.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchfossil,
 }:
 
 {
@@ -7,13 +8,12 @@
     let
       self = {
         pname = "arcan";
-        version = "0.6.3.3";
+        version = "0-unstable-2025-08-22";
 
-        src = fetchFromGitHub {
-          owner = "letoram";
-          repo = "arcan";
-          rev = self.version;
-          hash = "sha256-YH3VGU3gSR5gqHnAlA2vrzU8vasKd0hOpc+2ludnV+Y=";
+        src = fetchfossil {
+          url = "https://chiselapp.com/user/letoram/repository/arcan";
+          rev = "152a24d5193c169a25e07ec0994dd0bf3e60afdb2016090cb1e73d2f78ce3a8d";
+          hash = "sha256-TBq3eg4vF07wz23gnESTtB3RXKG9gJObuI6KTs74AcI=";
         };
       };
     in
