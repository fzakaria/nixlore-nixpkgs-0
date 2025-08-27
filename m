From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tmon: don't inherit makeFlags from kernel
Date: Wed, 27 Aug 2025 00:49:42 +0000
Message-ID: <437349.patch.7529762a6fb4@nixpkgs.nixlore.dev>
In-Reply-To: <437349@nixpkgs.nixlore.dev>
References: <437349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437349/commits/7529762a6fb4040ee2dedbb79f56e5873ae853fe
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmon broke with the addition of unwrapped compilers to
kernelModuleMakeFlags. Apply the same fix as with perf (see #429818) and
manually pass ARCH and CROSS_COMPILE.

Fixes: e9b2edb ("linux: un-simplify toolchain selection")
---
 pkgs/os-specific/linux/tmon/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/tmon/default.nix b/pkgs/os-specific/linux/tmon/default.nix
index 9b3b04753458..2968d0b2c2bc 100644
--- a/pkgs/os-specific/linux/tmon/default.nix
+++ b/pkgs/os-specific/linux/tmon/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   kernel,
-  kernelModuleMakeFlags,
   ncurses,
 }:
 
@@ -18,7 +17,9 @@ stdenv.mkDerivation {
     cd tools/thermal/tmon
   '';
 
-  makeFlags = kernelModuleMakeFlags ++ [
+  makeFlags = [
+    "ARCH=${stdenv.hostPlatform.linuxArch}"
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
     "INSTALL_ROOT=\"$(out)\""
     "BINDIR=bin"
   ];
