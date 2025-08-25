From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.v4l2loopback: Fix makeFlags for utils
Date: Mon, 25 Aug 2025 06:18:31 +0000
Message-ID: <436682.patch.c429080c2702@nixpkgs.nixlore.dev>
In-Reply-To: <436682@nixpkgs.nixlore.dev>
References: <436682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436682/commits/c429080c270281145e161627ad523daa773e8639
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not pass makeFlags to the utils build. It only works with building
kernel modules.

Fixes #436300.
---
 pkgs/os-specific/linux/v4l2loopback/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index a43048ea1c49..6ca2efdfc275 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation {
     sed -i '/depmod/d' Makefile
   '';
 
+  # Don't use makeFlags for this
+  postBuild = ''
+    make utils
+  '';
+
   nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
 
   postInstall = ''
@@ -46,6 +51,7 @@ stdenv.mkDerivation {
   makeFlags = kernelModuleMakeFlags ++ [
     "KERNELRELEASE=${kernel.modDirVersion}"
     "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "v4l2loopback.ko"
   ];
 
   meta = {
