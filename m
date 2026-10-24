From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcftools: move helper scripts to a separate output
Date: Sat, 24 Oct 2026 10:27:14 +0000
Message-ID: <578268.patch.76352acaf57c@nixpkgs.nixlore.dev>
In-Reply-To: <578268@nixpkgs.nixlore.dev>
References: <578268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578268/commits/76352acaf57c8ff696f323ba0f017e89893500e3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The perl/python helper scripts (plot-vcfstats, vcfutils.pl, guess-ploidy.py, ...)
now live in the `scripts` output, so `out` no longer depends on perl and python.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bc/bcftools/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/bc/bcftools/package.nix b/pkgs/by-name/bc/bcftools/package.nix
index c6385aea7150..bcfcdb7976b2 100644
--- a/pkgs/by-name/bc/bcftools/package.nix
+++ b/pkgs/by-name/bc/bcftools/package.nix
@@ -10,6 +10,7 @@
   curl,
   perl,
   python3,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -24,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZwlrnfCUwrBpS1CfwPtw1To94ygbK4qoGeiuhkDPm2Q=";
   };
 
+  # The perl/python helper scripts go to `scripts` so that `out` does not depend on perl and python
+  outputs = [
+    "out"
+    "scripts"
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     perl
@@ -36,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     xz
     curl
+    # Interpreters for the helper scripts' shebangs
+    perl
+    python3
   ];
 
   nativeCheckInputs = [
@@ -43,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   makeFlags = [
     "HSTDIR=${htslib}"
@@ -55,10 +66,23 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs test/
   '';
 
+  postInstall = ''
+    for f in "$out"/bin/*; do
+      if [[ "$(basename "$f")" != bcftools ]]; then
+        moveToOutput "bin/$(basename "$f")" "$scripts"
+      fi
+    done
+  '';
+
   enableParallelBuilding = true;
 
   doCheck = true;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -68,5 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/samtools/bcftools/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.mimame ];
+    mainProgram = "bcftools";
   };
 })
