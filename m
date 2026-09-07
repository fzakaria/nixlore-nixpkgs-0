From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glasgow: build fx2 firmware with sdcc 4.5.0
Date: Mon, 07 Sep 2026 19:57:33 +0000
Message-ID: <561005.patch.ee934d7e8a1d@nixpkgs.nixlore.dev>
In-Reply-To: <561005@nixpkgs.nixlore.dev>
References: <561005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561005/commits/ee934d7e8a1d524208082a37cb5ccf17c7391290
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glasgow/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
index 09ce3f00a1f9..1acfc0fe2b19 100644
--- a/pkgs/by-name/gl/glasgow/package.nix
+++ b/pkgs/by-name/gl/glasgow/package.nix
@@ -4,10 +4,14 @@
   fetchFromGitHub,
   icestorm,
   nextpnr,
-  sdcc,
+  sdcc_4_5,
   yosys,
 }:
 
+let
+  # The firmware must match glasgow's checked-in blob byte for byte, so libfx2 needs the same sdcc.
+  fx2 = python3Packages.fx2.override { sdcc = sdcc_4_5; };
+in
 python3Packages.buildPythonApplication rec {
   pname = "glasgow";
   version = "0-unstable-2025-07-25";
@@ -32,19 +36,21 @@ python3Packages.buildPythonApplication rec {
   };
 
   nativeBuildInputs = [
-    sdcc
+    sdcc_4_5
   ];
 
   build-system = [
     python3Packages.pdm-backend
   ];
 
-  dependencies = with python3Packages; [
+  dependencies = [
+    fx2
+  ]
+  ++ (with python3Packages; [
     aiohttp
     amaranth
     cobs
     enum-tools
-    fx2
     importlib-resources
     libusb1
     packaging
@@ -52,7 +58,7 @@ python3Packages.buildPythonApplication rec {
     pyvcd
     typing-extensions
     tqdm
-  ];
+  ]);
 
   nativeCheckInputs = [
     # pytestCheckHook discovers way less tests
@@ -69,10 +75,10 @@ python3Packages.buildPythonApplication rec {
   __darwinAllowLocalNetworking = true;
 
   preBuild = ''
-    make -C firmware/fx2 GIT_TREE_DIRTY=0 GIT_REV_SHORT=${firmwareGitRev} LIBFX2=${python3Packages.fx2}/share/libfx2
+    make -C firmware/fx2 GIT_TREE_DIRTY=0 GIT_REV_SHORT=${firmwareGitRev} LIBFX2=${fx2}/share/libfx2
 
     # Normalize the .ihex file, see ./software/deploy-firmware.sh.
-    ${python3Packages.python.withPackages (p: [ p.fx2 ])}/bin/python firmware/fx2/normalize.py \
+    ${python3Packages.python.withPackages (_: [ fx2 ])}/bin/python firmware/fx2/normalize.py \
       firmware/fx2/build/firmware.ihex firmware/fx2/glasgow.ihex
 
     # Ensure the compiled firmware is exactly the same as the one shipped in the repo.
