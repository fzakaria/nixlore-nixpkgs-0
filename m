From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sane-backends: use `finalAttrs` pattern
Date: Mon, 08 Sep 2025 19:37:52 +0000
Message-ID: <441285.patch.8b942e782972@nixpkgs.nixlore.dev>
In-Reply-To: <441285@nixpkgs.nixlore.dev>
References: <441285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441285/commits/8b942e7829728b2fe65d5f589bb24f5192298a35
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/backends/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 5daa76bf0aa3..670cca15d499 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -42,14 +42,14 @@
   scanSnapDriversPackage ? sane-drivers.epjitsu,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sane-backends";
   version = "1.4.0";
 
   src = fetchFromGitLab {
     owner = "sane-project";
     repo = "backends";
-    rev = "refs/tags/${version}";
+    tag = finalAttrs.version;
     hash = "sha256-e7Wjda+CobYatblvVCGkMAO2aWrdSCp7q+qIEGnGDCY=";
   };
 
@@ -131,8 +131,8 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-lockdir=/var/lock/sane"
   ]
-  ++ lib.optional (avahi != null) "--with-avahi"
-  ++ lib.optional (libusb1 != null) "--with-usb";
+  ++ lib.optionals (avahi != null) [ "--with-avahi" ]
+  ++ lib.optionals (libusb1 != null) [ "--with-usb" ];
 
   # autoconf check for HAVE_MMAP is never set on cross compilation.
   # The pieusb backend fails compilation if HAVE_MMAP is not set.
@@ -142,7 +142,6 @@ stdenv.mkDerivation rec {
 
   postInstall =
     let
-
       compatFirmware =
         extraFirmware
         ++ lib.optional (gt68xxFirmware != null) {
@@ -160,7 +159,6 @@ stdenv.mkDerivation rec {
         mkdir -p $out/share/sane/${f.backend}
         ln -sv ${f.src} $out/share/sane/${f.backend}/${f.name}
       '';
-
     in
     ''
       mkdir -p $out/etc/udev/rules.d/ $out/etc/udev/hwdb.d
@@ -208,4 +206,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = [ lib.maintainers.symphorien ];
   };
-}
+})
