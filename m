From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glasgow: fix build
Date: Wed, 15 Jul 2026 12:18:14 +0000
Message-ID: <542220.patch.d1039f17b547@nixpkgs.nixlore.dev>
In-Reply-To: <542220@nixpkgs.nixlore.dev>
References: <542220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542220/commits/d1039f17b547a4ba504b073a75dbeb6c02519729
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glasgow/package.nix | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
index 9c9a4c44f328..ef05b07e02b4 100644
--- a/pkgs/by-name/gl/glasgow/package.nix
+++ b/pkgs/by-name/gl/glasgow/package.nix
@@ -2,13 +2,30 @@
   lib,
   python3,
   fetchFromGitHub,
+  fetchPypi,
   sdcc,
   yosys,
   icestorm,
   nextpnr,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  # glasgow uses importlib_resources' open_text(), removed in 7.x; pin it to 6.x.
+  pythonPackages = python3.pkgs.overrideScope (
+    final: prev: {
+      importlib-resources = prev.importlib-resources.overridePythonAttrs (old: rec {
+        version = "6.5.2";
+        src = fetchPypi {
+          pname = "importlib_resources";
+          inherit version;
+          hash = "sha256-GF+Hre9bzCiESdmPtPugfOp4vANkVd1ExfxKL+eP7Sw=";
+        };
+        doCheck = false;
+      });
+    }
+  );
+in
+pythonPackages.buildPythonApplication rec {
   pname = "glasgow";
   version = "0-unstable-2025-12-22";
   # Similar to `pdm show`, but without the commit counter
@@ -36,10 +53,10 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   build-system = [
-    python3.pkgs.pdm-backend
+    pythonPackages.pdm-backend
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with pythonPackages; [
     aiohttp
     amaranth
     cobs
@@ -54,7 +71,7 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeCheckInputs = [
     # pytestCheckHook discovers way less tests
-    python3.pkgs.unittestCheckHook
+    pythonPackages.unittestCheckHook
     icestorm
     nextpnr
     yosys
@@ -67,10 +84,10 @@ python3.pkgs.buildPythonApplication rec {
   __darwinAllowLocalNetworking = true;
 
   preBuild = ''
-    make -C firmware GIT_REV_SHORT=${firmwareGitRev} LIBFX2=${python3.pkgs.fx2}/share/libfx2
+    make -C firmware GIT_REV_SHORT=${firmwareGitRev} LIBFX2=${pythonPackages.fx2}/share/libfx2
 
     # Normalize the .ihex file, see ./software/deploy-firmware.sh.
-    ${python3.withPackages (p: [ p.fx2 ])}/bin/python firmware/normalize.py \
+    ${pythonPackages.python.withPackages (p: [ p.fx2 ])}/bin/python firmware/normalize.py \
       firmware/glasgow.ihex firmware/glasgow.ihex
 
     # Ensure the compiled firmware is exactly the same as the one shipped in the repo.
