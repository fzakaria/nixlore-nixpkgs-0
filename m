From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] last-resort: build from source
Date: Fri, 13 Nov 2026 12:44:41 +0000
Message-ID: <587657.patch.10b5cf26f30b@nixpkgs.nixlore.dev>
In-Reply-To: <587657@nixpkgs.nixlore.dev>
References: <587657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587657/commits/10b5cf26f30b7e16b67299bd8c64855ca8554e54
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/last-resort/bash.patch  | 21 +++++++++++++
 pkgs/by-name/la/last-resort/package.nix | 39 ++++++++++++++++++-------
 2 files changed, 49 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/la/last-resort/bash.patch

diff --git a/pkgs/by-name/la/last-resort/bash.patch b/pkgs/by-name/la/last-resort/bash.patch
new file mode 100644
index 000000000000..828aef9b1134
--- /dev/null
+++ b/pkgs/by-name/la/last-resort/bash.patch
@@ -0,0 +1,21 @@
+diff --git a/build.sh b/build.sh
+index 3a657d3..f553b9d 100755
+--- a/build.sh
++++ b/build.sh
+@@ -1,4 +1,6 @@
+-#!/usr/bin/env sh
++#!/usr/bin/env bash
++
++set -euxo pipefail
+ 
+ # Get the absolute path to the bash script
+ DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null && pwd )"
+@@ -40,7 +42,7 @@ rm LastResortHE-Regular.otf temp.ttf temp2.ttf
+ 
+ python3 scripts/lastresort13to12.py cmap-f13.ttx
+ afdko mergefonts font2.ufo mergefonts.map font.ufo
+-sed -i "" "s/ResortHE/Resort/g ; s/ High-Efficiency//g" font2.ufo/fontinfo.plist
++sed -i "s/ResortHE/Resort/g ; s/ High-Efficiency//g" font2.ufo/fontinfo.plist
+ sed "s/ High-Efficiency//g" < features.fea > features2.fea
+ 
+ # Build a temporary name-keyed OpenType/CFF font (OTF)
diff --git a/pkgs/by-name/la/last-resort/package.nix b/pkgs/by-name/la/last-resort/package.nix
index 442e71ffb209..dc6392f50ad2 100644
--- a/pkgs/by-name/la/last-resort/package.nix
+++ b/pkgs/by-name/la/last-resort/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenvNoCC,
-  fetchurl,
+  fetchFromGitHub,
+  python3,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -10,22 +12,37 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
   strictDeps = true;
-  enableParallelBuilding = false; # nothing to build
+  enableParallelBuilding = false; # nothing to parallelize
   doCheck = false; # no tests to run
 
-  src = fetchurl {
-    url = "https://github.com/unicode-org/last-resort-font/releases/download/${finalAttrs.version}/LastResortHE-Regular.ttf";
-    hash = "sha256-y3wiYsuGoz5736vQpRdG5ziw3RCSQSbEUwxBTF/H5LY=";
+  src = fetchFromGitHub {
+    owner = "unicode-org";
+    repo = "last-resort-font";
+    tag = finalAttrs.version;
+    hash = "sha256-kbuXVQnfuenjsMnxdOdgo20B/Dw7vV8+jI76FqTxgtc=";
   };
 
-  dontUnpack = true;
+  patches = [
+    ./bash.patch
+  ];
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m 0644 $src $out/share/fonts/truetype/LastResortHE-Regular.ttf
+  postPatch = ''
+    patchShebangs --build ./build.sh
+  '';
 
-    runHook postInstall
+  nativeBuildInputs = [
+    (python3.withPackages (
+      pypkgs: with pypkgs; [
+        afdko
+      ]
+    ))
+    installFonts
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ./build.sh
+    runHook postBuild
   '';
 
   meta = {
