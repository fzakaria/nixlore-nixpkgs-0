From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rshim-user-space: drop busybox dependency
Date: Mon, 18 Aug 2025 09:07:10 +0000
Message-ID: <434679.patch.7f729db61426@nixpkgs.nixlore.dev>
In-Reply-To: <434679@nixpkgs.nixlore.dev>
References: <434679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434679/commits/7f729db61426da23eeb306e5456d114118ed1c7c
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current busybox runtime dependency, we ran into
issues originated in busybox being more minimal than the
full component.

Example:
[root@nixos:~]# bfb-install -r rshim0 -b installer.bfb
Checking if local host has root access...
lspci: invalid option -- 's'
BusyBox v1.36.1 () multi-call binary.

Usage: lspci [-mk]

List all PCI devices

	-m	Parsable output
	-k	Show driver
Checking if rshim driver is running locally...

Fix this by using the "full" dependency versions.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/rs/rshim-user-space/package.nix | 31 +++++++++++++++-----
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
index db830029690e..5422e9ce5068 100644
--- a/pkgs/by-name/rs/rshim-user-space/package.nix
+++ b/pkgs/by-name/rs/rshim-user-space/package.nix
@@ -1,16 +1,23 @@
 {
-  stdenv,
-  lib,
-  fetchFromGitHub,
   autoconf,
   automake,
+  bashNonInteractive,
+  coreutils,
+  fetchFromGitHub,
+  fuse,
+  gawk,
+  gnugrep,
+  gnused,
+  lib,
+  libusb1,
   makeBinaryWrapper,
-  pkg-config,
   pciutils,
-  libusb1,
-  fuse,
-  busybox,
+  pkg-config,
+  procps,
   pv,
+  stdenv,
+  which,
+  util-linux,
   withBfbInstall ? true,
 }:
 
@@ -58,8 +65,16 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/bfb-install \
       --set PATH ${
         lib.makeBinPath [
-          busybox
+          bashNonInteractive
+          coreutils
+          gawk
+          gnugrep
+          gnused
+          pciutils
+          procps
           pv
+          util-linux
+          which
         ]
       }
   '';
