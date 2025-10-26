From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsampler: 0.6.1 -> 1.0.1
Date: Sun, 26 Oct 2025 01:56:23 +0000
Message-ID: <455689.patch.5d2efc302b3e@nixpkgs.nixlore.dev>
In-Reply-To: <455689@nixpkgs.nixlore.dev>
References: <455689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455689/commits/5d2efc302b3eeed0788a13179c72579cc33db28c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsampler/package.nix | 32 +++++++++++-----------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/qs/qsampler/package.nix b/pkgs/by-name/qs/qsampler/package.nix
index 1abc916de994..9b248ba193f2 100644
--- a/pkgs/by-name/qs/qsampler/package.nix
+++ b/pkgs/by-name/qs/qsampler/package.nix
@@ -2,47 +2,41 @@
   lib,
   stdenv,
   fetchurl,
-  autoconf,
-  automake,
-  libtool,
+  cmake,
   pkg-config,
+  qt6,
   liblscp,
   libgig,
-  libsForQt5,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qsampler";
-  version = "0.6.1";
+  version = "1.0.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/qsampler/qsampler-${finalAttrs.version}.tar.gz";
-    sha256 = "1wr7k739zx2nz00b810f60g9k3y92w05nfci987hw7y2sks9rd8j";
+    hash = "sha256-cvdnVE3FmsgLy5s6N2nX+2fM4Nyri+rUaxQQeWGluxo=";
   };
 
   nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
+    cmake
     pkg-config
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ];
+
   buildInputs = [
     liblscp
-    libgig
-    libsForQt5.qtbase
+    qt6.qtbase
   ];
 
-  preConfigure = "make -f Makefile.svn";
-
-  enableParallelBuilding = true;
+  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libgig ]}" ];
 
   meta = {
-    homepage = "http://www.linuxsampler.org";
-    description = "Graphical frontend to LinuxSampler";
+    homepage = "https://qsampler.sourceforge.io";
+    description = "LinuxSampler GUI front-end application";
     mainProgram = "qsampler";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
