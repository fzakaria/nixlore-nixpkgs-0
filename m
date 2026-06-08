From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dtrx: enable tests + more archivers
Date: Mon, 08 Jun 2026 01:58:17 +0000
Message-ID: <529351.patch.2a41b5985f0a@nixpkgs.nixlore.dev>
In-Reply-To: <529351@nixpkgs.nixlore.dev>
References: <529351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529351/commits/2a41b5985f0ac0fede492d5f9eca8d6856737f78
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

defaulting `arjSupport` to false simply because it's not supported
on so many platforms right now (e.g.
`pkgsCross.aarch64-multiplatform.arj` fails).
---
 pkgs/by-name/dt/dtrx/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/by-name/dt/dtrx/package.nix b/pkgs/by-name/dt/dtrx/package.nix
index d0e2c1e10f1d..49949f116e0b 100644
--- a/pkgs/by-name/dt/dtrx/package.nix
+++ b/pkgs/by-name/dt/dtrx/package.nix
@@ -1,14 +1,18 @@
 {
+  arj,
   binutils,
+  brotli,
   bzip2,
   cabextract,
   cpio,
+  dtrx,
   fetchFromGitHub,
   gitUpdater,
   gnutar,
   gzip,
   lhasa,
   lib,
+  lrzip,
   lzip,
   p7zip,
   python3Packages,
@@ -17,24 +21,30 @@
   unshield,
   unzip,
   xz,
+  zstd,
+  arjSupport ? false,
   unrarSupport ? false,
   unzipSupport ? false,
 }:
 let
   archivers = [
     binutils
+    brotli
     bzip2
     cabextract
     cpio
     gnutar
     gzip
     lhasa
+    lrzip
     lzip
     p7zip
     rpm
     unshield
     xz
+    zstd
   ]
+  ++ lib.optional arjSupport arj
   ++ lib.optional unrarSupport unrar
   ++ lib.optional unzipSupport unzip;
 in
@@ -58,7 +68,28 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
+  nativeCheckInputs = archivers ++ [
+    python3Packages.pyaml
+  ];
+
+  postPatch = ''
+    patchShebangs --build tests/compare.py
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    tests/compare.py '^(?!download and extract$)(?!password zip noninteractive$).*'
+    runHook postCheck
+  '';
+
+  doCheck = arjSupport && unrarSupport && unzipSupport;
+
   passthru.updateScript = gitUpdater { };
+  passthru.tests.dtrx-full = dtrx.override {
+    arjSupport = true;
+    unrarSupport = true;
+    unzipSupport = true;
+  };
 
   meta = {
     description = "Do The Right Extraction: A tool for taking the hassle out of extracting archives";
