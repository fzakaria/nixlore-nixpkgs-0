From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfaview: 9.21.1 -> 9.22.10
Date: Tue, 29 Jul 2025 09:21:05 +0000
Message-ID: <429304.patch.2a0312a98c84@nixpkgs.nixlore.dev>
In-Reply-To: <429304@nixpkgs.nixlore.dev>
References: <429304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429304/commits/2a0312a98c849e64162eb641ba73acb482b8ff23
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add `xcb-util-cursor` as runtime dependency to provide `libxcb-cursor.so.0`.

Signed-off-by: Jan-Niklas Burfeind <git@aiyionpri.me>
---
 pkgs/by-name/al/alfaview/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
index 69b9f0873523..4bf6432e714a 100644
--- a/pkgs/by-name/al/alfaview/package.nix
+++ b/pkgs/by-name/al/alfaview/package.nix
@@ -21,16 +21,17 @@
   libgbm,
   openssl,
   systemd,
+  xcb-util-cursor,
   xorg,
 }:
 
 stdenv.mkDerivation rec {
   pname = "alfaview";
-  version = "9.21.1";
+  version = "9.22.10";
 
   src = fetchurl {
     url = "https://assets.alfaview.com/stable/linux/deb/${pname}_${version}.deb";
-    hash = "sha256-/Wue2Ag+ofv3z33PfpI7SlZWsGUjY33nOEcx5xPh5CA=";
+    hash = "sha256-xZnpi0xKdPuKera3bJYLjfKB9nwgFyBYQ5P7teTvyn8=";
   };
 
   nativeBuildInputs = [
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
     openssl
     stdenv.cc.cc
     systemd
+    xcb-util-cursor
     xorg.libX11
     xorg.xcbutilwm
     xorg.xcbutilimage
