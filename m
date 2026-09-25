From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aalib: refactor, adopt, fix license
Date: Fri, 25 Sep 2026 10:10:59 +0000
Message-ID: <566796.patch.ca954cde522d@nixpkgs.nixlore.dev>
In-Reply-To: <566796@nixpkgs.nixlore.dev>
References: <566796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566796/commits/ca954cde522da5401a3a4214c3c63268c22315a6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- convert hash to sri
- add patch comment to darwin patch
- move attributes around until nixpkgs-hammering was happy
---
 pkgs/by-name/aa/aalib/package.nix | 45 +++++++++++++++++--------------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 576f7ffd2550..a1c477f72160 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -9,11 +9,6 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "aalib";
   version = "1.4rc5";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/aa-project/aalib-${finalAttrs.version}.tar.gz";
-    sha256 = "1vkh19gb76agvh4h87ysbrgy82hrw88lnsvhynjf4vng629dmpgv";
-  };
-
   outputs = [
     "bin"
     "dev"
@@ -21,7 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
     "info"
   ];
-  setOutputFlags = false; # Doesn't support all the flags
+
+  src = fetchurl {
+    url = "mirror://sourceforge/aa-project/aalib-${finalAttrs.version}.tar.gz";
+    hash = "sha256-+93akjDPbuKk9XBrSxHiGQrkX17aHwQJ3E+Zs14KcO4=";
+  };
 
   patches = [
     # Fix implicit `int` on `main` error with newer versions of clang
@@ -29,11 +28,26 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix build against opaque aalib API
     ./ncurses-6.5.patch
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin.patch ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # fixes build on darwin
+    ./darwin.patch
+  ];
+
+  buildInputs = [ ncurses ];
+
+  setOutputFlags = false; # Doesn't support all the flags
+  configureFlags = [
+    "--without-x"
+    "--with-ncurses=${ncurses.dev}"
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
 
   preConfigure =
     # The configure script does the correct thing when 'system' is already set
-    # Export it explicitly in case __structuredAttrs is true.
+    # Export it explicitly for __structuredAttrs.
     ''
       export system
       appendToVar configureFlags \
@@ -50,17 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail 'powerpc*) dynamic_linker=no ;;' ""
     '';
 
-  buildInputs = [ ncurses ];
-
-  configureFlags = [
-    "--without-x"
-    "--with-ncurses=${ncurses.dev}"
-  ];
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
-
   postInstall = ''
     mkdir -p $dev/bin
     mv $bin/bin/aalib-config $dev/bin/aalib-config
@@ -69,7 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "ASCII art graphics library";
+    homepage = "https://aa-project.sourceforge.net/aalib";
+    license = lib.licenses.lgpl2Plus; # multiple files have LGPL header with the "any later version"
+    maintainers = with lib.maintainers; [ quantenzitrone ];
     platforms = lib.platforms.unix;
-    license = lib.licenses.lgpl2;
   };
 })
