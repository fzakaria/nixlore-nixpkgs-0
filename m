From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-root: 0.15.0-unstable-2026-02-12 -> 0.16.0
Date: Sun, 05 Apr 2026 13:03:54 +0000
Message-ID: <506941.patch.9ec3e45cd764@nixpkgs.nixlore.dev>
In-Reply-To: <506941@nixpkgs.nixlore.dev>
References: <506941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506941/commits/9ec3e45cd764734d3d7d80ebb2b74a142d1daef1
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/u-/u-root/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/u-/u-root/package.nix b/pkgs/by-name/u-/u-root/package.nix
index 88558bc4834c..2033398e6245 100644
--- a/pkgs/by-name/u-/u-root/package.nix
+++ b/pkgs/by-name/u-/u-root/package.nix
@@ -5,7 +5,7 @@
   coreutils,
   bash,
   nix-update-script,
-  fetchpatch,
+  u-root-cmds,
 
   linuxManualConfig,
   fetchurl,
@@ -14,22 +14,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "u-root";
-  version = "0.15.0-unstable-2026-02-12";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "u-root";
     repo = "u-root";
-    rev = "0f23b8374acf4f00b457c69c13c3fe73dd5bab86";
-    hash = "sha256-RwEegwzBpw0r0fPyNhB35hyaAcqSt8dUmYf2N5WrpQQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QHLVkQJkgTSB9a/QLgl4SKrWje0OhtBpa56zGQK8m+o=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/u-root/u-root/commit/aeeb2aafd6a35416d5941b496e44a94594021424.patch";
-      hash = "sha256-h+b/s9NkreQfFWezEup1DpQjfyiJpHQGTD/RyKmkF8s=";
-    })
-  ];
-
   vendorHash = null;
 
   subPackages = [ "." ];
@@ -62,6 +55,7 @@ buildGoModule (finalAttrs: {
       allowImportFromDerivation = true;
     };
     updateScript = nix-update-script { };
+    tests.u-root-cmds = u-root-cmds;
   };
 
   meta = {
@@ -70,6 +64,8 @@ buildGoModule (finalAttrs: {
       u-root can create a one-binary root file system (initramfs) containing a busybox-like set of tools written in Go.
 
       The package exposes `u-root.kernel-amd64` passthru for a minimal and pre-configured kernel to be used locally with QEMU.
+
+      The u-root commands are available as `u-root-cmds`.
     '';
     homepage = "https://u-root.org/";
     downloadPage = "https://github.com/u-root/u-root";
