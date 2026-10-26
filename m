From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsidplayfp: 3.1.1 -> 3.1.2
Date: Mon, 26 Oct 2026 14:36:49 +0000
Message-ID: <579251.patch.fc919c97c81c@nixpkgs.nixlore.dev>
In-Reply-To: <579251@nixpkgs.nixlore.dev>
References: <579251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579251/commits/fc919c97c81c278cf9e1c569ecb80f1cd25ea6ea
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsidplayfp/package.nix | 25 ++++--------------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index 181296f30061..9f3e0695f73e 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   makeFontsConf,
   gitUpdater,
   testers,
@@ -15,19 +14,20 @@
   libusb1,
   perl,
   pkg-config,
+  writableTmpDirAsHomeHook,
   xa,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsidplayfp";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libsidplayfp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-c2LzjFwPdk/Di9Eh6E5sBwup+DD5IPXRJYjlnSBBNJU=";
+    hash = "sha256-j5Cm/tBjzcN/NiRuh02xLcwjbO3ER8Rvd4leQA8xIEI=";
   };
 
   outputs = [
@@ -39,19 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  patches = [
-    (fetchpatch {
-      name = "0001-libsidplayfp-CVE-2026-111148.patch";
-      url = "https://github.com/libsidplayfp/libsidplayfp/commit/20413d5df77bf74bbeed50b10fce19826c9d4b00.patch";
-      # Was fixed after v5 SID support was added, which can have a non-zero trailer length. For SIDs before that, always zero.
-      postFetch = ''
-        substituteInPlace $out \
-          --replace-fail '(m_fileOffset + m_trailerLen)' 'm_fileOffset'
-      '';
-      hash = "sha256-dJ3Umk1Lvrd97Ra+iak7ReRZSdRHO4iGC69B8J50IMc=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs .
   '';
@@ -65,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals docSupport [
     doxygen
     graphviz
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -81,11 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  preBuild = ''
-    # Reduce noise from fontconfig during doc building
-    export XDG_CACHE_HOME=$TMPDIR
-  '';
-
   buildFlags = [ "all" ] ++ lib.optionals docSupport [ "doc" ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
