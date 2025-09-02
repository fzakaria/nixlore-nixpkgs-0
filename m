From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextpnr: fix build by overriding apycula version
Date: Tue, 02 Sep 2025 19:11:05 +0000
Message-ID: <439687.patch.59e8cf08d25f@nixpkgs.nixlore.dev>
In-Reply-To: <439687@nixpkgs.nixlore.dev>
References: <439687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439687/commits/59e8cf08d25f86faaed063b4d74903b0dd12c077
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextpnr/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index fcfbc48c6f9f..1e3102da4028 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -6,7 +6,7 @@
   boost,
   python3,
   eigen,
-  python3Packages,
+  fetchPypi,
   icestorm,
   trellis,
   llvmPackages,
@@ -38,6 +38,23 @@ let
     rev = "06d3b424dd0e52d678087c891c022544238fb9e3";
     hash = "sha256-nmyFFUO+/J2lb+lPATEjdYq0d21P1fN3N94JXR8brZ0=";
   };
+
+  python = python3.override {
+    self = python3;
+    packageOverrides = _: super: {
+      # override neccessary until next release comes out which supports 0.21
+      # https://github.com/YosysHQ/nextpnr/issues/1546
+      apycula = super.apycula.overridePythonAttrs rec {
+        version = "0.18";
+
+        src = fetchPypi {
+          inherit version;
+          pname = "Apycula";
+          hash = "sha256-nUaXnx4xFNH5wKZRaFXt0uLAgLm5/dTSKhiZQoSL8pg=";
+        };
+      };
+    };
+  };
 in
 
 stdenv.mkDerivation rec {
@@ -53,13 +70,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    python3
+    python
   ]
   ++ (lib.optional enableGui wrapQtAppsHook);
   buildInputs = [
     boostPython
     eigen
-    python3Packages.apycula
+    python.pkgs.apycula
   ]
   ++ (lib.optional enableGui qtbase)
   ++ (lib.optional stdenv.cc.isClang llvmPackages.openmp);
@@ -78,7 +95,7 @@ stdenv.mkDerivation rec {
       "-DICESTORM_INSTALL_PREFIX=${icestorm}"
       "-DTRELLIS_INSTALL_PREFIX=${trellis}"
       "-DTRELLIS_LIBDIR=${trellis}/lib/trellis"
-      "-DGOWIN_BBA_EXECUTABLE=${python3Packages.apycula}/bin/gowin_bba"
+      "-DGOWIN_BBA_EXECUTABLE=${python.pkgs.apycula}/bin/gowin_bba"
       "-DUSE_OPENMP=ON"
       "-DHIMBAECHEL_UARCH=all"
       "-DHIMBAECHEL_GOWIN_DEVICES=all"
