From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disk_indicator: fix version, license
Date: Wed, 29 Jul 2026 02:23:31 +0000
Message-ID: <546923.patch.96539b04e122@nixpkgs.nixlore.dev>
In-Reply-To: <546923@nixpkgs.nixlore.dev>
References: <546923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546923/commits/96539b04e12209d76b4121220e546b325dffb32c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/disk_indicator/package.nix | 27 +++++++++++-----------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/di/disk_indicator/package.nix b/pkgs/by-name/di/disk_indicator/package.nix
index 01cb82f987ce..848ebeaf590d 100644
--- a/pkgs/by-name/di/disk_indicator/package.nix
+++ b/pkgs/by-name/di/disk_indicator/package.nix
@@ -3,11 +3,15 @@
   stdenv,
   fetchFromGitHub,
   libx11,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation {
   pname = "disk-indicator";
-  version = "unstable-2018-12-18";
+  version = "0.2.1-unstable-2018-12-18";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MeanEYE";
@@ -18,30 +22,27 @@ stdenv.mkDerivation {
 
   buildInputs = [ libx11 ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postPatch = ''
     # avoid -Werror
-    substituteInPlace Makefile --replace "-Werror" ""
+    substituteInPlace Makefile --replace-fail "-Werror" ""
     # avoid host-specific options
-    substituteInPlace Makefile --replace "-march=native" ""
+    substituteInPlace Makefile --replace-fail "-march=native" ""
     # fix signal handler signature
     substituteInPlace src/main.c --replace-fail "void handle_signal()" "void handle_signal(int sig)"
   '';
 
-  postConfigure = ''
-    patchShebangs ./configure.sh
-    ./configure.sh --all
-  '';
+  configureScript = "./configure.sh";
 
   makeFlags = [
-    "COMPILER=${stdenv.cc.targetPrefix}cc"
+    "COMPILER=${lib.getExe stdenv.cc}"
   ];
 
   installPhase = ''
     runHook preInstall
-
-    mkdir -p "$out/bin"
-    cp ./disk_indicator "$out/bin/"
-
+    mkdir -p $out/bin
+    installBin disk_indicator
     runHook postInstall
   '';
 
@@ -53,7 +54,7 @@ stdenv.mkDerivation {
       Small program for Linux that will turn your Scroll, Caps or Num Lock LED
       or LED on your ThinkPad laptop into a hard disk activity indicator.
     '';
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
   };
 }
