From: "PoshPoro" <poshestporo1@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] etterna: fix replay directory location
Date: Sun, 25 Jan 2026 01:06:55 +0000
Message-ID: <483517.patch.fcd7819d4993@nixpkgs.nixlore.dev>
In-Reply-To: <483517@nixpkgs.nixlore.dev>
References: <483517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483517/commits/fcd7819d4993784099f9585f8ef20bbb86e5f65a
X-GitHub-Login: PoshestPoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etterna/package.nix | 35 +++++++++++++++--------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index 842495a98dab..2b68167f4423 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -1,20 +1,20 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeDesktopItem,
-  copyDesktopItems,
-  # deps
-  cmake,
-  pkg-config,
-  openssl,
-  libGLU,
-  xorg,
-  alsa-lib,
-  libjack2,
-  libpulseaudio,
-  libogg,
-  sse2neon,
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeDesktopItem
+, copyDesktopItems
+, # deps
+  cmake
+, pkg-config
+, openssl
+, libGLU
+, xorg
+, alsa-lib
+, libjack2
+, libpulseaudio
+, libogg
+, sse2neon
+,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "etterna";
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # https://github.com/etternagame/etterna/pull/1396
     ./0001-Add-aarch64-linux-support.patch
+    ./0002-change-replay-dirs.patch
   ];
 
   nativeBuildInputs = [
