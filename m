From: "Ari Lotter" <arilotter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acsccid: 1.1.8 -> 1.1.12
Date: Mon, 25 Aug 2025 20:51:41 +0000
Message-ID: <436882.patch.60795c8b3ca7@nixpkgs.nixlore.dev>
In-Reply-To: <436882@nixpkgs.nixlore.dev>
References: <436882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436882/commits/60795c8b3ca7af0c0da9aca5aa8008bae93b714d
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acsccid/package.nix | 31 +++++++++++------------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ac/acsccid/package.nix b/pkgs/by-name/ac/acsccid/package.nix
index 28cb34aa4bce..5e6864b1e21e 100644
--- a/pkgs/by-name/ac/acsccid/package.nix
+++ b/pkgs/by-name/ac/acsccid/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
   autoconf,
+  autoconf-archive,
   automake,
   libtool,
   gettext,
@@ -14,20 +15,19 @@
   libiconv,
 }:
 
-stdenv.mkDerivation rec {
-  version = "1.1.8";
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.1.12";
   pname = "acsccid";
 
-  src = fetchFromGitHub {
-    owner = "acshk";
-    repo = "acsccid";
-    tag = "v${version}";
-    sha256 = "12aahrvsk21qgpjwcrr01s742ixs44nmjkvcvqyzhqb307x1rrn3";
+  src = fetchurl {
+    url = "mirror://sourceforge/acsccid/acsccid-${finalAttrs.version}.tar.bz2";
+    sha256 = "sha256-KPYHWlSUpWjOL9hmbEifb0pRWZtE+8k5Dh3bSNPMxb0=";
   };
 
   nativeBuildInputs = [
     pkg-config
     autoconf
+    autoconf-archive
     automake
     libtool
     gettext
@@ -50,19 +50,12 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   postPatch = ''
-    sed -e s_/bin/echo_echo_g -i src/Makefile.am
+    substituteInPlace src/Makefile.in \
+      --replace-fail '$(INSTALL_UDEV_RULE_FILE)' ""
     patchShebangs src/convert_version.pl
     patchShebangs src/create_Info_plist.pl
   '';
 
-  preConfigure = ''
-    libtoolize --force
-    aclocal
-    autoheader
-    automake --force-missing --add-missing
-    autoconf
-  '';
-
   meta = {
     description = "PC/SC driver for Linux/Mac OS X and it supports ACS CCID smart card readers";
     longDescription = ''
@@ -78,9 +71,9 @@ stdenv.mkDerivation rec {
         services.pcscd.enable = true;
         services.pcscd.plugins = [ pkgs.acsccid ];
     '';
-    homepage = src.meta.homepage;
+    homepage = "http://acsccid.sourceforge.net";
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
