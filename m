From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libgphoto2: enable strictDeps
Date: Fri, 04 Dec 2026 08:09:55 +0000
Message-ID: <597400.patch.a95905a0c284@nixpkgs.nixlore.dev>
In-Reply-To: <597400@nixpkgs.nixlore.dev>
References: <597400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597400/commits/a95905a0c28476b82532cef2264834950a54d82d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgphoto2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index 4ea08ea78d6e..d29df664e215 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildPackages,
   autoreconfHook,
+  bashNonInteractive,
   pkg-config,
   gettext,
   libusb1,
@@ -28,6 +29,8 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ pkg-config ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
     libtool
@@ -35,6 +38,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of gphoto2-config, gphoto2-port-config, check-ptp-camera
     gettext
     libjpeg
     libtool # for libltdl
