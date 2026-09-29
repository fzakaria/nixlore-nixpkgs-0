From: "r-xyz" <100710244+r-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ideamaker: 5.2.2.8570 --> 5.5.0.8810
Date: Tue, 29 Sep 2026 00:04:33 +0000
Message-ID: <568057.patch.30a189095ae2@nixpkgs.nixlore.dev>
In-Reply-To: <568057@nixpkgs.nixlore.dev>
References: <568057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568057/commits/30a189095ae2ca453bfbbdb37a9f0c456859a3ba
X-GitHub-Login: r-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated ideamaker to [5.5.0.8810](https://www.raise3d.com/news/ideamaker-5-5-0-release-notes/)
Added libvlc dependency
---
 pkgs/by-name/id/ideamaker/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index f4d55a9be41e..a341ea71ad78 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -12,8 +12,9 @@
   lib,
   libGLU,
   libpsl,
-  qt5,
+  libsForQt5,
   libredirect,
+  libvlc,
   libx11,
   lz4,
   makeDesktopItem,
@@ -26,7 +27,7 @@
 }:
 let
   pname = "ideamaker";
-  version = "5.2.2.8570";
+  version = "5.5.0.8810";
   semver = lib.strings.concatStringsSep "." (lib.lists.init (builtins.splitVersion version));
   description = "Raise3D's 3D slicer software";
 in
@@ -34,7 +35,7 @@ stdenv.mkDerivation {
   inherit pname version;
   src = fetchurl {
     url = "https://downcdn.raise3d.com/ideamaker/release/${semver}/ideaMaker_${version}-ubuntu_amd64.deb";
-    hash = "sha256-kXcgVuuPTMWoOCrEztiedJrZrTbFx1xHyzzh4y2b0UA=";
+    hash = "sha256-EXvRxU5AWbFSn4acw9n9Q003r/GB9q/iL5qD0wo+LDM=";
   };
 
   nativeBuildInputs = [
@@ -55,8 +56,9 @@ stdenv.mkDerivation {
     gtk3
     nghttp2
     libpsl
-    qt5.qtbase
-    qt5.qtwayland
+    libsForQt5.qtbase
+    libsForQt5.qt5.qtwayland
+    libvlc
   ];
 
   installPhase = ''
