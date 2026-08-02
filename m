From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgphoto2: fix build on macOS
Date: Sun, 02 Aug 2026 15:52:31 +0000
Message-ID: <548463.patch.d1ca460de801@nixpkgs.nixlore.dev>
In-Reply-To: <548463@nixpkgs.nixlore.dev>
References: <548463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548463/commits/d1ca460de801d2003fa836c48cea6debe72ea23e
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We remove `libgphoto2` from its own package.nix inputs (it is an
unused argument) and move `gettext` from nativeBuildInputs to
buildInputs, since `libgphoto2` links against it.
---
 pkgs/by-name/li/libgphoto2/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index d9567a060145..4ea08ea78d6e 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -9,7 +9,6 @@
   libusb1,
   libtool,
   libexif,
-  libgphoto2,
   libjpeg,
   curl,
   libxml2,
@@ -31,21 +30,18 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
-    gettext
     libtool
     pkg-config
   ];
 
   buildInputs = [
+    gettext
     libjpeg
     libtool # for libltdl
     libusb1
     curl
     libxml2
     gd
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    gettext
   ];
 
   doInstallCheck = true;
