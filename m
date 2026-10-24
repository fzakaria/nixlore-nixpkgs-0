From: "tioan" <tioan@dunwyn.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: use upstreams forked unoconv
Date: Sat, 24 Oct 2026 17:32:59 +0000
Message-ID: <578404.patch.000f83ba7a3c@nixpkgs.nixlore.dev>
In-Reply-To: <578404@nixpkgs.nixlore.dev>
References: <578404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578404/commits/000f83ba7a3c426935e915134982d5a4295e3298
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotenberg passes flags that only its own unoconv fork understands, e.g.
--disable-update-indexes when a client sends updateIndexes=false
(paperless-ngx 3.x always does). Plain unoconv 0.9.0 exits with status
255 on it, so every such LibreOffice conversion returns HTTP 500.

Manual backport: Gotenberg 8.34.0 pins unoconverter v0.3.0, so use that
version, and remove the Python 3.12+ incompatible distutils usage with
the two upstream commits that went into unoconverter v0.5.0 instead of
5.patch, which leaves the LooseVersion call in the listener in place.

(cherry picked from commit a996e5dd1d5ed38391236a74415d21b849799646)

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/go/gotenberg/package.nix | 67 +++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index 1f1ebbe5b267..010ef7ca32d9 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -3,24 +3,77 @@
   buildGo126Module,
   chromium,
   fetchFromGitHub,
+  fetchpatch,
   libreoffice,
   makeBinaryWrapper,
   pdftk,
   qpdf,
-  unoconv,
   mktemp,
   makeFontsConf,
   liberation_ttf_v2,
   exiftool,
   pdfcpu,
+  makeWrapper,
   nixosTests,
   nix-update-script,
+  stdenvNoCC,
 }:
 let
   fontsConf = makeFontsConf { fontDirectories = [ liberation_ttf_v2 ]; };
   jre' = libreoffice.unwrapped.jdk;
   libreoffice' = "${libreoffice}/lib/libreoffice/program/soffice.bin";
   inherit (lib) getExe;
+
+  unoconverter = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "unoconverter";
+    version = "0.3.0";
+
+    src = fetchFromGitHub {
+      owner = "gotenberg";
+      repo = "unoconverter";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-HLmv9qGpqG2H9P6hywuBeKvDYaVmWDQE2rk7rYoF6F4=";
+    };
+
+    patches = [
+      # Remove compatibility fixes for very old LO/OO
+      # https://github.com/gotenberg/unoconverter/pull/5
+      (fetchpatch {
+        url = "https://github.com/gotenberg/unoconverter/commit/22c69eef64fbefda9e56c49a95f518e2957bec0d.patch";
+        hash = "sha256-VG27CneaIQeLLPmNZZrWeQ3xVM08NCsi8zqeKfHVt1s=";
+      })
+      (fetchpatch {
+        url = "https://github.com/gotenberg/unoconverter/commit/5940b20d7c225825e886bd21f8c6c79241b1c8aa.patch";
+        hash = "sha256-gQh6s4u4one+m3vv+ccSdbN+vNMVeqXfBSnhvWppHn0=";
+      })
+    ];
+
+    postPatch = ''
+      substituteInPlace unoconv \
+        --replace-fail "#!/usr/bin/env python" "#!${libreoffice.unwrapped.python.interpreter}"
+    '';
+
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dt $out/bin unoconv
+      wrapProgram "$out/bin/unoconv" \
+        --set-default UNO_PATH "${libreoffice.unwrapped}/lib/libreoffice/program/"
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Python script for interacting with LibreOffice";
+      homepage = "https://github.com/gotenberg/unoconverter";
+      license = lib.licenses.mit;
+      mainProgram = "unoconv";
+    };
+  });
 in
 buildGo126Module (finalAttrs: {
   pname = "gotenberg";
@@ -42,6 +95,12 @@ buildGo126Module (finalAttrs: {
 
   postPatch = ''
     find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${finalAttrs.src}#g' {} \;
+
+    if ! grep -q "https://raw.githubusercontent.com/gotenberg/unoconverter/v${unoconverter.version}/unoconv" build/Dockerfile; then
+      unoconverter_version=$(grep -oP 'https://raw\.githubusercontent\.com/gotenberg/unoconverter/v\K[0-9]+\.[0-9]+\.[0-9]+(?=/unoconv)' build/Dockerfile)
+      echo "Our unoconverter version ${unoconverter.version} does not match upstream's version $unoconverter_version"
+      exit 1
+    fi
   '';
 
   nativeBuildInputs = [ makeBinaryWrapper ];
@@ -57,7 +116,7 @@ buildGo126Module (finalAttrs: {
     libreoffice
     pdftk
     qpdf
-    unoconv
+    unoconverter
     pdfcpu
     mktemp
     jre'
@@ -67,7 +126,7 @@ buildGo126Module (finalAttrs: {
     export CHROMIUM_BIN_PATH=${getExe chromium}
     export PDFTK_BIN_PATH=${getExe pdftk}
     export QPDF_BIN_PATH=${getExe qpdf}
-    export UNOCONVERTER_BIN_PATH=${getExe unoconv}
+    export UNOCONVERTER_BIN_PATH=${getExe unoconverter}
     export EXIFTOOL_BIN_PATH=${getExe exiftool}
     export PDFCPU_BIN_PATH=${getExe pdfcpu}
     # LibreOffice needs all of these set to work properly
@@ -100,7 +159,7 @@ buildGo126Module (finalAttrs: {
       --set PDFCPU_BIN_PATH "${getExe pdfcpu}" \
       --set PDFTK_BIN_PATH "${getExe pdftk}" \
       --set QPDF_BIN_PATH "${getExe qpdf}" \
-      --set UNOCONVERTER_BIN_PATH "${getExe unoconv}"
+      --set UNOCONVERTER_BIN_PATH "${getExe unoconverter}"
   '';
 
   passthru.updateScript = nix-update-script { };
