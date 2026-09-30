From: "rokokol" <git@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] epson_201310w: pin the version and patch the prebuilt libraries
Date: Wed, 30 Sep 2026 17:08:26 +0000
Message-ID: <568735.patch.7f1ce114e5c3@nixpkgs.nixlore.dev>
In-Reply-To: <568735@nixpkgs.nixlore.dev>
References: <568735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568735/commits/7f1ce114e5c3dd66b11adb7bf58110056f89d898
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source RPM holds two tarballs with their own versions, the driver
at 1.0.1 and the filter at 1.0.2. An automatic update of a single
version attribute would change the URL only, so the version is pinned
to the RPM's own 1.0.1-1 and nothing interpolates it.

libEpson_201310w.so needs libstdc++ and libgcc_s, but it has no
RUNPATH. It loads now only because the C++ filter already has those
libraries in its process. autoPatchelfHook with stdenv.cc.cc.lib sets
the RUNPATH of the library itself.

Assisted-by: Claude Code:claude-opus-5-5 (mostly)
---
 pkgs/by-name/ep/epson_201310w/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
index 0ca3df9c860b..a3ce15b5e4fc 100644
--- a/pkgs/by-name/ep/epson_201310w/package.nix
+++ b/pkgs/by-name/ep/epson_201310w/package.nix
@@ -3,23 +3,28 @@
   stdenv,
   fetchurl,
   rpmextract,
+  autoPatchelfHook,
   libjpeg,
   cups,
 }:
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "epson_201310w";
-  version = "1.0.1";
+  version = "1.0.1-1";
 
   src = fetchurl {
-    url = "https://download3.ebz.epson.net/dsc/f/03/00/15/64/77/6f825c323a9f4b8429e3f9f0f4e9c50b1b15f583/epson-inkjet-printer-201310w-${finalAttrs.version}-1.src.rpm";
+    url = "https://download3.ebz.epson.net/dsc/f/03/00/15/64/77/6f825c323a9f4b8429e3f9f0f4e9c50b1b15f583/epson-inkjet-printer-201310w-1.0.1-1.src.rpm";
     hash = "sha256-596qMon5KmMHe7mh+ykdpWeazJOCGA6HmmtvdGheRmA=";
   };
 
-  nativeBuildInputs = [ rpmextract ];
+  nativeBuildInputs = [
+    rpmextract
+    autoPatchelfHook
+  ];
 
   buildInputs = [
     libjpeg
     cups
+    stdenv.cc.cc.lib
   ];
 
   unpackPhase = ''
@@ -70,4 +75,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ nukdokplex ];
     platforms = [ "x86_64-linux" ];
   };
-})
+}
