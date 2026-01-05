From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] bonzomatic: modernize
Date: Mon, 05 Jan 2026 20:59:24 +0000
Message-ID: <477278.patch.5916bda8556e@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/5916bda8556e4e9c737468b922e11658fc4a6909
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cda702855f81e8d544ee5346a8d3c525e681a470)
---
 pkgs/by-name/bo/bonzomatic/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index ec3024b8cf8f..e1ee65d74f21 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -10,18 +10,20 @@
   libXcursor,
   libXinerama,
   libXrandr,
-  xorg,
+  xinput,
+  libXi,
+  libXext,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bonzomatic";
   version = "2023-06-15";
 
   src = fetchFromGitHub {
     owner = "Gargaj";
     repo = "bonzomatic";
-    tag = version;
-    sha256 = "sha256-hwK3C+p1hRwnuY2/vBrA0QsJGIcJatqq+U5/hzVCXEg=";
+    tag = finalAttrs.version;
+    hash = "sha256-hwK3C+p1hRwnuY2/vBrA0QsJGIcJatqq+U5/hzVCXEg=";
   };
 
   postPatch = ''
@@ -33,6 +35,7 @@ stdenv.mkDerivation rec {
     cmake
     makeWrapper
   ];
+
   buildInputs = [
     alsa-lib
     fontconfig
@@ -40,13 +43,14 @@ stdenv.mkDerivation rec {
     libXcursor
     libXinerama
     libXrandr
-    xorg.xinput
-    xorg.libXi
-    xorg.libXext
+    xinput
+    libXi
+    libXext
   ];
 
   postFixup = ''
-    wrapProgram $out/bin/bonzomatic --prefix LD_LIBRARY_PATH : "${alsa-lib}/lib"
+    wrapProgram $out/bin/bonzomatic \
+      --prefix LD_LIBRARY_PATH : "${lib.getLib alsa-lib}/lib"
   '';
 
   meta = {
@@ -60,4 +64,4 @@ stdenv.mkDerivation rec {
     ];
     mainProgram = "bonzomatic";
   };
-}
+})
