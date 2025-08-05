From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winetricks: apply patch to make WINE_BIN and WINESERVER_BIN overridable
Date: Tue, 05 Aug 2025 08:45:52 +0000
Message-ID: <431117.patch.840d0b1fb353@nixpkgs.nixlore.dev>
In-Reply-To: <431117@nixpkgs.nixlore.dev>
References: <431117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431117/commits/840d0b1fb3533e597fc5a76f4540a69ef9d1ec44
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/winetricks.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
index dee2a107e9d2..e60a739c20c9 100644
--- a/pkgs/applications/emulators/wine/winetricks.nix
+++ b/pkgs/applications/emulators/wine/winetricks.nix
@@ -13,6 +13,7 @@
   gnused,
   gnugrep,
   bash,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,6 +22,15 @@ stdenv.mkDerivation rec {
 
   src = (callPackage ./sources.nix { }).winetricks;
 
+  patches = [
+    (fetchpatch {
+      # make WINE_BIN and WINESERVER_BIN overridable
+      # see https://github.com/NixOS/nixpkgs/issues/338367
+      url = "https://github.com/Winetricks/winetricks/commit/1d441b422d9a9cc8b0a53fa203557957ca1adc44.patch";
+      hash = "sha256-AYXV2qLHlxuyHC5VqUjDu4qi1TcAl2pMSAi8TEp8db4=";
+    })
+  ];
+
   buildInputs = [
     perl
     which
@@ -48,6 +58,8 @@ stdenv.mkDerivation rec {
   postInstall = ''
     sed -i \
       -e '2i PATH="${pathAdd}:$PATH"' \
+      -e '2i : "''${WINESERVER_BIN:=/run/current-system/sw/bin/wineserver}"' \
+      -e '2i : "''${WINE_BIN:=/run/current-system/sw/bin/.wine}"' \
       "$out/bin/winetricks"
   '';
 
