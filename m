From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linuxPackages.nvidiaPackages.legacy_390: patch up to kernel 7.1
Date: Sun, 25 Oct 2026 08:49:53 +0000
Message-ID: <578687.patch.ed5e1186ab52@nixpkgs.nixlore.dev>
In-Reply-To: <578687@nixpkgs.nixlore.dev>
References: <578687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578687/commits/ed5e1186ab525ffb86cfe3c3ddf803037eb1898d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78b56b354dedc154de223838d9a89da32f60cdb9)
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index e1c5b87d5562..45624c90df71 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -24,13 +24,6 @@ let
     };
 
   selectHighestVersion = a: b: if lib.versionOlder a.version b.version then b else a;
-
-  # Source corresponding to https://aur.archlinux.org/packages/nvidia-390xx-dkms
-  aurPatches = fetchgit {
-    url = "https://aur.archlinux.org/nvidia-390xx-utils.git";
-    rev = "cf1a1c571c425b4b66d12e468fc4ce45a397c583";
-    hash = "sha256-SERB5ihOroagJn7apAiqjUckbrfP2FZPCuTLWcBccoM=";
-  };
 in
 rec {
   mkDriver = generic;
@@ -189,7 +182,16 @@ rec {
     };
 
   # Last one supporting x86
-  legacy_390 = generic {
+  legacy_390 =
+    let
+      # Source corresponding to https://aur.archlinux.org/packages/nvidia-390xx-dkms
+      aurPatches = fetchgit {
+        url = "https://aur.archlinux.org/nvidia-390xx-utils.git";
+        rev = "2df85fee07fffc9a889c3dde21899ef209ac2d55";
+        hash = "sha256-pWEH0GFuSD8rUafcg2weDFeOMqGrS437hUijOUMFz4k=";
+      };
+    in
+    generic {
       version = "390.157";
       sha256_32bit = "sha256-VdZeCkU5qct5YgDF8Qgv4mP7CVHeqvlqnP/rioD3B5k=";
       sha256_64bit = "sha256-W+u8puj+1da52BBw+541HxjtxTSVJVPL3HHo/QubMoo=";
@@ -212,8 +214,11 @@ rec {
         "gcc-15.patch"
         "kernel-6.15.patch"
         "kernel-6.17.patch"
+        "kernel-6.19.patch"
+        "kernel-6.18-nv_workqueue_flush.patch"
+        "kernel-7.0.patch"
       ];
-      broken = kernel.kernelAtLeast "6.18";
+      broken = kernel.kernelAtLeast "7.2";
 
       # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
       # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
