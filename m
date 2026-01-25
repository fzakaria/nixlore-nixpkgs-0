From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] etterna: fix replay directory location
Date: Sun, 25 Jan 2026 01:07:02 +0000
Message-ID: <483517.patch.46b0494f7164@nixpkgs.nixlore.dev>
In-Reply-To: <483517@nixpkgs.nixlore.dev>
References: <483517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483517/commits/46b0494f716441214a1e1493d4f056ff70916bfe
X-GitHub-Login: PoshestPoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etterna/package.nix  | 35 ++++++++++++++--------------
 pkgs/by-name/fz/fzf-make/package.nix |  6 ++---
 2 files changed, 21 insertions(+), 20 deletions(-)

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
diff --git a/pkgs/by-name/fz/fzf-make/package.nix b/pkgs/by-name/fz/fzf-make/package.nix
index 9bce264bc85b..789c44dbac92 100644
--- a/pkgs/by-name/fz/fzf-make/package.nix
+++ b/pkgs/by-name/fz/fzf-make/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "fzf-make";
-  version = "0.65.0";
+  version = "0.67.0";
 
   src = fetchFromGitHub {
     owner = "kyu08";
     repo = "fzf-make";
     tag = "v${version}";
-    hash = "sha256-KL2dRyfwwa365hEMeVixAP9DFx3QObJVeesj95tOUmo=";
+    hash = "sha256-ciUixT+ELBL90rPe1wUyp41ZL2a6YhEDY+n66cOB1xk=";
   };
 
-  cargoHash = "sha256-QaR0Se8ecNKj7OcngwEOrK63VT200D+/Xm3RaIiLdec=";
+  cargoHash = "sha256-pVkoxMYcPUjzpN3nbyECtLS8wXo78P1ybOdl3P05Zkc=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
