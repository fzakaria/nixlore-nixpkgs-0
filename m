From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ubpm: 1.10.0 -> 1.13.0
Date: Tue, 11 Nov 2025 03:25:46 +0000
Message-ID: <460553.patch.9167e2edbb6d@nixpkgs.nixlore.dev>
In-Reply-To: <460553@nixpkgs.nixlore.dev>
References: <460553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460553/commits/9167e2edbb6d4ebd671d917122eb441c281a1e06
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/LazyT/ubpm/releases/tag/1.13.0
Diff: https://codeberg.org/LazyT/ubpm/compare/1.10.0...1.13.0
---
 pkgs/by-name/ub/ubpm/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ub/ubpm/package.nix b/pkgs/by-name/ub/ubpm/package.nix
index 04ef9da72b77..258189f57174 100644
--- a/pkgs/by-name/ub/ubpm/package.nix
+++ b/pkgs/by-name/ub/ubpm/package.nix
@@ -3,29 +3,23 @@
   lib,
   fetchFromGitea,
   libsForQt5,
-  fetchpatch,
+  udev,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ubpm";
-  version = "1.10.0";
+  version = "1.13.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "LazyT";
     repo = "ubpm";
     rev = finalAttrs.version;
-    hash = "sha256-BUUn1WyLT7nm4I+2SpO1ZtIf8isGDy8Za15SiO7sXL8=";
+    hash = "sha256-lS9SVWTk7Obr3g9YsqJcEL+4dxzTQ+Z98C3lFEsn3Tw=";
+    fetchSubmodules = true;
   };
 
-  patches = [
-    # fixes qmake for nix
-    (fetchpatch {
-      url = "https://codeberg.org/LazyT/ubpm/commit/f18841d6473cab9aa2a9d4c02392b8e103245ef6.diff";
-      hash = "sha256-lgXWu8PUUCt66btj6hVgOFXz3U1BJM3ataSo1MpHkfU=";
-    })
-  ];
-
   preConfigure = ''
     cd ./sources/
   '';
@@ -38,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qmake
     libsForQt5.qttools
     libsForQt5.wrapQtAppsHook
+    pkg-config
   ];
 
   # *.so plugins are being wrapped automatically which breaks them
@@ -48,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qtserialport
     libsForQt5.qtconnectivity
     libsForQt5.qtcharts
+    udev
   ];
 
   meta = {
