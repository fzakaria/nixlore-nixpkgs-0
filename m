From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beebeep: use stdenv mkDerivation
Date: Wed, 23 Jul 2025 23:29:26 +0000
Message-ID: <427907.patch.54a5a0eb5bfa@nixpkgs.nixlore.dev>
In-Reply-To: <427907@nixpkgs.nixlore.dev>
References: <427907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427907/commits/54a5a0eb5bfa6562fb6f473794dbe2291c5d9cd4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beebeep/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beebeep/package.nix b/pkgs/by-name/be/beebeep/package.nix
index 42a6dd4dc932..ed9138531aaa 100644
--- a/pkgs/by-name/be/beebeep/package.nix
+++ b/pkgs/by-name/be/beebeep/package.nix
@@ -2,10 +2,11 @@
   lib,
   fetchzip,
   autoPatchelfHook,
-  libsForQt5,
+  stdenv,
+  qt5,
 }:
 
-libsForQt5.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "beebeep";
   version = "5.8.6";
 
@@ -15,11 +16,11 @@ libsForQt5.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    libsForQt5.wrapQtAppsHook
+    qt5.wrapQtAppsHook
     autoPatchelfHook
   ];
 
-  buildInputs = with libsForQt5; [
+  buildInputs = with qt5; [
     qtbase
     qtmultimedia
     qtx11extras
