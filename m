From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] balatro: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:16 +0000
Message-ID: <511832.patch.2941f003641a@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/2941f003641a8bbcf029feb21b97dd743d16bbd9
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balatro/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index 0b7e85ad56e7..52a39552b6a8 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -5,7 +5,7 @@
   love,
   lovely-injector,
   curl,
-  p7zip,
+  _7zz,
   copyDesktopItems,
   makeWrapper,
   makeDesktopItem,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    p7zip
+    _7zz
     copyDesktopItems
     makeWrapper
   ];
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     tmpdir=$(mktemp -d)
-    7z x ${finalAttrs.src} -o$tmpdir -y
+    7zz x ${finalAttrs.src} -o$tmpdir -y
 
     if [ -d "$tmpdir/assets" ]; then
       mv "$tmpdir/assets/"* "$tmpdir/"
@@ -136,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     }
 
     loveFile=game.love
-    7z a -tzip $loveFile $tmpdir/*
+    7zz a -tzip $loveFile $tmpdir/*
 
     runHook postBuild
   '';
