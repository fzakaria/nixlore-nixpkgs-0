From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] transcribe: 9.70.3 -> 9.70.4, libpng12 -> libpng
Date: Fri, 23 Oct 2026 15:32:36 +0000
Message-ID: <577920.patch.0b2ff9e313ba@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/0b2ff9e313ba09ce1f924b03bfa77dca8a7c623e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- built and ran on `x86_64-linux`
- this is unfree and closed source, I can't really tell whether I tested enough to make sure it's fine. But I suppose unfree just is like this, nothing I can really do here.
---
 pkgs/by-name/tr/transcribe/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/transcribe/package.nix b/pkgs/by-name/tr/transcribe/package.nix
index 5ce9371f4b49..3075a3e16f49 100644
--- a/pkgs/by-name/tr/transcribe/package.nix
+++ b/pkgs/by-name/tr/transcribe/package.nix
@@ -16,20 +16,20 @@
   libsm,
   libx11,
   libxtst,
-  libpng12,
+  libpng,
   pango,
   zlib,
 }:
 
 stdenv.mkDerivation rec {
   pname = "transcribe";
-  version = "9.70.3";
+  version = "9.70.4";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchzip {
         url = "https://www.seventhstring.com/xscribe/downlo/xscsetup-${version}.tar.gz";
-        sha256 = "sha256-cQ57anI41314cxdziV+9TLVfMsicD7KRn7yrJyyvQ6A=";
+        hash = "sha256-JV/mUXw3lMdaNWZ1t1TzE5n92bO1Rs814USqHD6CG/g=";
       }
     else
       throw "Platform not supported";
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
       libx11
       libxtst
       libsm
-      libpng12
+      libpng
       gstreamer
       gst-plugins-base
       zlib
