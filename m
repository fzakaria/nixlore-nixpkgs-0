From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: add missing buildInput
Date: Sun, 18 Oct 2026 16:51:35 +0000
Message-ID: <575661.patch.eaf81feb02f1@nixpkgs.nixlore.dev>
In-Reply-To: <575661@nixpkgs.nixlore.dev>
References: <575661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575661/commits/eaf81feb02f195883f98b8cc8325de3949cff2d6
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifi/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index b3b88e786c7e..cdf3a1019c7b 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenvNoCC,
+  stdenv,
   dpkg,
   fetchurl,
   nixosTests,
@@ -9,7 +9,7 @@
   jdk25_headless,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "unifi-controller";
   version = "10.6.106";
 
@@ -28,6 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    stdenv.cc.cc.lib
     systemd
   ];
 
