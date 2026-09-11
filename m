From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-areca: 4.0.3 -> 6.0.1
Date: Fri, 11 Sep 2026 07:58:44 +0000
Message-ID: <562201.patch.24b59629f8d8@nixpkgs.nixlore.dev>
In-Reply-To: <562201@nixpkgs.nixlore.dev>
References: <562201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562201/commits/24b59629f8d8afd87cd6d5aa234e2467d08dfbd1
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-areca/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
index d1d98d0eb590..549bc54ac4ad 100644
--- a/pkgs/by-name/fc/fcitx5-areca/package.nix
+++ b/pkgs/by-name/fc/fcitx5-areca/package.nix
@@ -2,22 +2,27 @@
   lib,
   stdenv,
   cmake,
+  dbus,
   fcitx5,
   fetchFromGitHub,
+  fontconfig,
   go,
-  pkg-config,
+  libinput,
   ninja,
   nix-update-script,
+  pkg-config,
+  sdl3,
+  udev,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-areca";
-  version = "4.0.3";
+  version = "6.0.1";
 
   src = fetchFromGitHub {
     owner = "xhkzeroone";
     repo = "ArecaIME";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tjNKRU3yTIOGxkpE2RSuTa7lLZtQvFcUQ0ELCQyinVc=";
+    hash = "sha256-ud7dwE912TN8z3CWtzuVxygYAB4xV5mBo83SyrUUt+0=";
     fetchSubmodules = true;
   };
 
@@ -33,7 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    dbus
     fcitx5
+    fontconfig
+    libinput
+    sdl3
+    udev
   ];
 
   preConfigure = ''
