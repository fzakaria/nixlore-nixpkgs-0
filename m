From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] lightburn: switch to `_7zz` and auto unpack
Date: Mon, 20 Apr 2026 18:54:24 +0000
Message-ID: <511832.patch.b7fcdb0e0e45@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/b7fcdb0e0e45baa7a3f83f1c43e57483bcbb3f5e
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightburn/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/lightburn/package.nix b/pkgs/by-name/li/lightburn/package.nix
index efb78c8c2655..00def2281ab2 100644
--- a/pkgs/by-name/li/lightburn/package.nix
+++ b/pkgs/by-name/li/lightburn/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  p7zip,
+  _7zz,
   nss,
   nspr,
   libusb1,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    p7zip
+    _7zz
     autoPatchelfHook
     copyDesktopItems
     makeWrapper
@@ -52,9 +52,9 @@ stdenv.mkDerivation rec {
     fontconfig
   ];
 
-  unpackPhase = ''
-    7z x $src
-  '';
+  # preserve same behavior as previous manual unpack to the current dir
+  # and avoid automatic move to extracted subdir
+  sourceRoot = ".";
 
   desktopItems = [
     (makeDesktopItem {
