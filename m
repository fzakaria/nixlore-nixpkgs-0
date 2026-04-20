From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] exactaudiocopy: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:21 +0000
Message-ID: <511832.patch.6c55c412133d@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/6c55c412133dcbe6301e3ba5b81b0a321a890a02
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exactaudiocopy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ex/exactaudiocopy/package.nix b/pkgs/by-name/ex/exactaudiocopy/package.nix
index ad012b56dea6..5b005257da60 100644
--- a/pkgs/by-name/ex/exactaudiocopy/package.nix
+++ b/pkgs/by-name/ex/exactaudiocopy/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   makeDesktopItem,
   imagemagick,
-  p7zip,
+  _7zz,
   wine,
   writeShellScriptBin,
   symlinkJoin,
@@ -31,14 +31,14 @@ let
 
     nativeBuildInputs = [
       imagemagick
-      p7zip
+      _7zz
     ];
 
     buildCommand = ''
       mkdir -p $out
       _tmp=$(mktemp -d)
       cd $_tmp
-      7z x -aoa ${eac_exe}
+      7zz x -aoa ${eac_exe}
       chmod -R 755 .
       cp ${cygwin} cygwin1.tar.xz
       tar xf cygwin1.tar.xz
@@ -46,7 +46,7 @@ let
       rm -rf usr
       rm cygwin1.tar.xz
       cp -r * $out
-      7z x EAC.exe
+      7zz x EAC.exe
       convert .rsrc/1033/ICON/29.ico -thumbnail 128x128 -alpha on -background none -flatten "$out/eac.ico.128.png"
     '';
   };
