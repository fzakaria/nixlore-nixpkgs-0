From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] usbmuxd: switch to finalAttrs
Date: Tue, 09 Jun 2026 17:51:26 +0000
Message-ID: <530024.patch.c8b3b1bdc36f@nixpkgs.nixlore.dev>
In-Reply-To: <530024@nixpkgs.nixlore.dev>
References: <530024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530024/commits/c8b3b1bdc36fb0ebe70cc17f6fc367b4fef40576
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3afae4043a8f2f069263a6fd3711525f253c0e94)
---
 pkgs/by-name/us/usbmuxd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usbmuxd/package.nix b/pkgs/by-name/us/usbmuxd/package.nix
index e60862e35ae7..7708e5f5cc60 100644
--- a/pkgs/by-name/us/usbmuxd/package.nix
+++ b/pkgs/by-name/us/usbmuxd/package.nix
@@ -8,7 +8,7 @@
   libusb1,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "usbmuxd";
   version = "1.1.1+date=2023-05-05";
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   ];
 
   preAutoreconf = ''
-    export RELEASE_VERSION=${version}
+    export RELEASE_VERSION=${finalAttrs.version}
   '';
 
   configureFlags = [
@@ -57,4 +57,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     mainProgram = "usbmuxd";
   };
-}
+})
