From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foomatic-filters: modernize
Date: Thu, 01 Jan 2026 12:46:00 +0000
Message-ID: <475888.patch.6cee19c60923@nixpkgs.nixlore.dev>
In-Reply-To: <475888@nixpkgs.nixlore.dev>
References: <475888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475888/commits/6cee19c60923946c63ddda98aa14742d32e5b843
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foomatic-filters/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-filters/package.nix b/pkgs/by-name/fo/foomatic-filters/package.nix
index 0ba0eb13fa3c..3a3eca5773a0 100644
--- a/pkgs/by-name/fo/foomatic-filters/package.nix
+++ b/pkgs/by-name/fo/foomatic-filters/package.nix
@@ -8,15 +8,16 @@
   cups,
   dbus,
   enscript,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-filters";
   version = "4.0.17";
 
   src = fetchurl {
-    url = "https://www.openprinting.org/download/foomatic/foomatic-filters-${version}.tar.gz";
-    sha256 = "1qrkgbm5jay2r7sh9qbyf0aiyrsl1mdc844hxf7fhw95a0zfbqm2";
+    url = "https://www.openprinting.org/download/foomatic/foomatic-filters-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ouLlPlAlceiO65AQxFoNVGcfFXB+4QT1ycIrWep6M+M=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -39,7 +40,8 @@ stdenv.mkDerivation rec {
   ];
 
   preConfigure = ''
-    substituteInPlace foomaticrip.c --replace /bin/bash ${stdenv.shell}
+    substituteInPlace foomaticrip.c \
+      --replace-fail /bin/bash ${stdenv.shell}
   '';
 
   # Workaround build failure on -fno-common toolchains like upstream
@@ -55,6 +57,9 @@ stdenv.mkDerivation rec {
     "CUPS_BACKENDS=$(out)/lib/cups/backend"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Foomatic printing filters";
     mainProgram = "foomatic-rip";
@@ -62,4 +67,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
   };
-}
+})
