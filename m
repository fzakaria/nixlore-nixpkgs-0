From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbutils: 018 -> 019
Date: Thu, 08 Jan 2026 06:08:55 +0000
Message-ID: <477979.patch.ece9ee93fad8@nixpkgs.nixlore.dev>
In-Reply-To: <477979@nixpkgs.nixlore.dev>
References: <477979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477979/commits/ece9ee93fad8ed8aea02f4e5bb4595458c2810f5
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebase `fix-paths.patch` to accomodate upstream changes in `lsusb.py`
- Update Darwin patch URL to homebrew-core as the old formula-patches
  repo is deprecated (hash unchanged).
---
 pkgs/by-name/us/usbutils/fix-paths.patch | 5 +++--
 pkgs/by-name/us/usbutils/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/us/usbutils/fix-paths.patch b/pkgs/by-name/us/usbutils/fix-paths.patch
index af522ac50d7b..87392c6171b0 100644
--- a/pkgs/by-name/us/usbutils/fix-paths.patch
+++ b/pkgs/by-name/us/usbutils/fix-paths.patch
@@ -1,12 +1,13 @@
 diff --git a/lsusb.py b/lsusb.py
-index bbc4dbb..8af1b1f 100755
+index 8f19ec4..ae81134 100755
 --- a/lsusb.py
 +++ b/lsusb.py
-@@ -27,8 +27,7 @@ showwakeup = False
+@@ -27,9 +27,7 @@ showwakeup = False
  
  prefix = "/sys/bus/usb/devices/"
  usbids = [
 -	"/usr/share/hwdata/usb.ids",
+-	"/usr/share/misc/usb.ids",
 -	"/usr/share/usb.ids",
 +	"@hwdata@/share/hwdata/usb.ids",
  ]
diff --git a/pkgs/by-name/us/usbutils/package.nix b/pkgs/by-name/us/usbutils/package.nix
index 41d14132a730..6a35cf9d797b 100644
--- a/pkgs/by-name/us/usbutils/package.nix
+++ b/pkgs/by-name/us/usbutils/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "usbutils";
-  version = "018";
+  version = "019";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/usb/usbutils/usbutils-${version}.tar.xz";
-    hash = "sha256-g/aLWbWFR1icACZugmcYZGJ1k6tDYtjIB/UO6pI8rZM=";
+    hash = "sha256-ZZ9AxEDjG6hlxSyBijPTumqXNJ4zU/ixmFF5yyqnHsU=";
   };
 
   patches = [
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (fetchpatch {
-      url = "https://raw.githubusercontent.com/Homebrew/formula-patches/24a6945778381a62ecdcc1d78bcc16b9f86778c1/usbutils/portable.patch";
+      url = "https://raw.githubusercontent.com/Homebrew/homebrew-core/1cf441a09f572566b1b7c4695a4d169d1177248a/Patches/usbutils/portable.patch";
       hash = "sha256-spTkWURij4sPLoWtDaWVMIk81AS5W+qUUOQL1pAZEvs=";
     })
   ];
