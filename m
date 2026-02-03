From: "Manuel Mendez" <git@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nootka: Add updateScript and other clean ups
Date: Tue, 03 Feb 2026 17:43:30 +0000
Message-ID: <486624.patch.76d6b891b830@nixpkgs.nixlore.dev>
In-Reply-To: <486624@nixpkgs.nixlore.dev>
References: <486624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486624/commits/76d6b891b830c099d951fbda2f7c66ac12b151aa
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add updateScript
* Change to fetchFromGitHub, looks like development moved to GitHub
* Drop with lib.maintainers
---
 pkgs/by-name/no/nootka/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/nootka/package.nix b/pkgs/by-name/no/nootka/package.nix
index 5e0a1fb1436b..bee48355ac54 100644
--- a/pkgs/by-name/no/nootka/package.nix
+++ b/pkgs/by-name/no/nootka/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   cmake,
   alsa-lib,
   fftwSinglePrec,
@@ -10,15 +10,19 @@
   libvorbis,
   soundtouch,
   qt5,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nootka";
+  # drop patch when updating to next release
   version = "2.0.2";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/nootka/nootka-${finalAttrs.version}-source.tar.bz2";
-    hash = "sha256-ZHdyLZ3+TCpQ77tcNuDlN2124qLDZu9DdH5x7RI1HIs=";
+  src = fetchFromGitHub {
+    owner = "SeeLook";
+    repo = "nootka";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-lRgFCPeIBefwsHMsE8eHLxT9GQUT0iUCyIrJz+mltp0=";
   };
 
   nativeBuildInputs = [
@@ -50,13 +54,15 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "cmake_minimum_required(VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Application for practicing playing musical scores and ear training";
     mainProgram = "nootka";
     homepage = "https://nootka.sourceforge.io/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      mmlb
+    maintainers = [
+      lib.maintainers.mmlb
     ];
     platforms = lib.platforms.linux;
   };
