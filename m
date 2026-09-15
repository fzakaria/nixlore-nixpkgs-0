From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: 2026.07 -> 2026.10
Date: Tue, 15 Sep 2026 21:02:43 +0000
Message-ID: <563708.patch.ca34cf784117@nixpkgs.nixlore.dev>
In-Reply-To: <563708@nixpkgs.nixlore.dev>
References: <563708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563708/commits/ca34cf784117a37bd438ac3724a287047ba4860a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 890fbf71752c..04499a6d9ae5 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -3,15 +3,11 @@
   lib,
   bc,
   bison,
-  dtc,
   fetchFromGitHub,
-  fetchpatch,
-  fetchurl,
   flex,
   gnutls,
   installShellFiles,
   libuuid,
-  meson-tools,
   ncurses,
   openssl,
   rkbin,
@@ -34,10 +30,12 @@
 }@pkgs:
 
 let
-  defaultVersion = "2026.07";
-  defaultSrc = fetchurl {
-    url = "https://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
-    hash = "sha256-eOi/w4L+OI+bVaodr4xWNSKgN3ebXUw0nRQV44HxJD4=";
+  defaultVersion = "2026.10";
+  defaultSrc = fetchFromGitHub {
+    owner = "u-boot";
+    repo = "u-boot";
+    tag = "v${defaultVersion}";
+    hash = "sha256-BXIpyAY+uKSohrdG4BxAo0zq4CYmh2z9rFw1jA7Yu8s=";
   };
 
   # Dependencies for the tools need to be included as either native or cross,
@@ -155,7 +153,7 @@ let
         __structuredAttrs = true;
 
         meta = {
-          homepage = "https://www.denx.de/wiki/U-Boot/";
+          homepage = "https://u-boot-project.org/";
           description = "Boot loader for embedded systems";
           license = lib.licenses.gpl2Plus;
           maintainers = with lib.maintainers; [
