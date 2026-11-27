From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tptp: 9.1.0 -> 10.0.0
Date: Fri, 27 Nov 2026 00:15:03 +0000
Message-ID: <593917.patch.8d90c8e1b218@nixpkgs.nixlore.dev>
In-Reply-To: <593917@nixpkgs.nixlore.dev>
References: <593917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593917/commits/8d90c8e1b21860845b7078399d29dd1505e2f0bf
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add updateScript (needs #593913)
---
 pkgs/by-name/tp/tptp/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tp/tptp/package.nix b/pkgs/by-name/tp/tptp/package.nix
index facf3819f4a9..426b6e0cfc7f 100644
--- a/pkgs/by-name/tp/tptp/package.nix
+++ b/pkgs/by-name/tp/tptp/package.nix
@@ -7,18 +7,19 @@
   perl,
   patchelf,
   curl,
+  directoryListingUpdater,
 }:
 
 stdenv.mkDerivation rec {
   pname = "TPTP";
-  version = "9.1.0";
+  version = "10.0.0";
 
   src = fetchurl {
     urls = [
       "https://tptp.org/TPTP/Distribution/TPTP-v${version}.tgz"
-      "https://tptp.org/TPTP/Archive/TPTP-v${version}.tgz"
+      "https://storage.googleapis.com/tptp-web/TPTP/Archive/TPTP-v${version}.tgz"
     ];
-    hash = "sha256-KylCpKEdjvXTzYU2MOi0FDrr4e6je2YB366+dxy3Xmo=";
+    hash = "sha256-8jwsuExQHyyUQaTAVhEdTbmh4H3HRCF2BWP/DikXSZ4=";
   };
 
   nativeBuildInputs = [
@@ -39,25 +40,24 @@ stdenv.mkDerivation rec {
 
     export TPTP=$sharedir
 
-    tcsh $sharedir/Scripts/tptp2T_install -default
-
-    substituteInPlace $sharedir/TPTP2X/tptp2X_install --replace /bin/mv mv
-    tcsh $sharedir/TPTP2X/tptp2X_install -default
-
     patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath ${lib.getLib curl}/lib $sharedir/Scripts/tptp4X
 
     mkdir -p $out/bin
-    ln -s $sharedir/TPTP2X/tptp2X $out/bin
     ln -s $sharedir/Scripts/tptp2T $out/bin
     ln -s $sharedir/Scripts/tptp4X $out/bin
   '';
 
+  passthru.updateScript = directoryListingUpdater {
+    url = "https://tptp.tptp.org/";
+    rev-prefix = "v";
+  };
+
   meta = {
     description = "Thousands of problems for theorem provers and tools";
     maintainers = with lib.maintainers; [
       raskin
     ];
-    # 6.3 GiB of data. Installation is unpacking and editing a few files.
+    # Gigabytes of data. Installation is unpacking and editing a few files.
     # No sense in letting Hydra build it.
     # Also, it is unclear what is covered by "verbatim" - we will edit configs
     hydraPlatforms = [ ];
