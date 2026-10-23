From: "pyuzerika" <pyuzerika@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: 3.13.0 -> 3.13.7, update depot_tools to fix pipes module removal
Date: Fri, 23 Oct 2026 13:18:46 +0000
Message-ID: <577856.patch.dc7fa544776b@nixpkgs.nixlore.dev>
In-Reply-To: <577856@nixpkgs.nixlore.dev>
References: <577856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577856/commits/dc7fa544776b7b1d516266cd21084cc23d8b41fc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/default.nix         | 10 +++++-----
 pkgs/development/compilers/dart/source/default.nix  |  4 ++--
 pkgs/development/compilers/flutter/engine/tools.nix |  4 ++--
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index 033da4699ddf..7f3796bdac6a 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dart";
-  version = "3.13.0";
+  version = "3.13.7";
 
   src =
     let
@@ -25,10 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
         aarch64-darwin = "macos-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-h5Alc/rNisrKx+4f5z+o0GaOBgZQFgaOLtbFyZxrHuA=";
-        aarch64-linux = "sha256-IBQaBlMyeTm7IMS4eyMSJr66ESjYqa7bswy1rxonkNQ=";
-        riscv64-linux = "sha256-VmvqaHCVsXv9W8+YdgnWAaW+THuDcc851O/6czx7WFE=";
-        aarch64-darwin = "sha256-GBLWAq7Qqc9ygck/UUoeGuz2DcNFxDN9uk/yj6jTmMo=";
+        x86_64-linux = "sha256-65mu0mbvvLYVxq4hwS9Sz+k1ufIIvMxf6n9kwh6Gcik=";
+        aarch64-linux = "sha256-iHy7djvEodbz18NKbqCPDwUhGAer+YwG1uQmOQfMrBo=";
+        riscv64-linux = "sha256-5pK43tSa0afzbDSXOyCGCFcEweTCzPqU+10ZcloW0Eg=";
+        aarch64-darwin = "sha256-n5cu4eETnLT4RfNcfHe+8mndLscnsjn7F6Lry2bQ+y8=";
       };
     in
     fetchurl {
diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 2345180b7590..da2202c8ae46 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -25,7 +25,7 @@
 }:
 
 let
-  version = "3.13.0";
+  version = "3.13.7";
 
   tools = callPackage ../../flutter/engine/tools.nix { inherit (stdenv) hostPlatform buildPlatform; };
 
@@ -76,7 +76,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-kw6bygtcy+yAPLX61CYzcA9l0GRZaI70hB5oY0xJEjU=";
+    outputHash = "sha256-KGTRx3z3FLivb+GdKHhlHJiA62jho2bBT0kJBOk3aA8=";
 
     buildCommand = ''
       mkdir source
diff --git a/pkgs/development/compilers/flutter/engine/tools.nix b/pkgs/development/compilers/flutter/engine/tools.nix
index 0076fab49667..4716324fe59b 100644
--- a/pkgs/development/compilers/flutter/engine/tools.nix
+++ b/pkgs/development/compilers/flutter/engine/tools.nix
@@ -9,8 +9,8 @@
   runCommand,
   darwin,
   writeShellScriptBin,
-  depot_toolsCommit ? "580b4ff3f5cd0dcaa2eacda28cefe0f45320e8f7",
-  depot_toolsHash ? "sha256-k+XQSYJQYc9vAUjwrRxaAlX/sK74W45m5byS31hSpwc=",
+  depot_toolsCommit ? "4be4e4628e093c4ad50210db5dcfa05a88280bda",
+  depot_toolsHash ? "sha256-OcqlbkciC0J8ShQqI5lMK/TeqNr9AkCjjckfmfIBvWA=",
   cipdCommit ? "7120a6a515089a3ff5d1f61ff4ee17750dc038af",
   cipdHashes ? {
     "linux-386" = "sha256-CshLfw49uglvWNwWE4K7ucBUF+IZlXDaIQsTXtFEJ8U=";
