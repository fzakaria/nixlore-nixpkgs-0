From: "Michael Serajnik" <dev@mser.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.yt6801: build with kernelModuleMakeFlags
Date: Thu, 22 Oct 2026 17:00:28 +0000
Message-ID: <577453.patch.f19200975c62@nixpkgs.nixlore.dev>
In-Reply-To: <577453@nixpkgs.nixlore.dev>
References: <577453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577453/commits/f19200975c624526f6fefad155674ca8fc33ebb4
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the kernel module make flags, `modules_install` neither signs
the module nor skips depmod. The output then lacks `yt6801.ko.cer` and
contains a module index of its own, so the NixOS module tree fails to
build.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/yt6801/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
index 470446e037ef..986fd23e83e9 100644
--- a/pkgs/os-specific/linux/yt6801/default.nix
+++ b/pkgs/os-specific/linux/yt6801/default.nix
@@ -4,6 +4,7 @@
   fetchzip,
   kmod,
   kernel,
+  kernelModuleMakeFlags,
 }:
 
 let
@@ -43,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'modprobe $(KFILE)' ""
   '';
 
-  makeFlags = [
+  makeFlags = kernelModuleMakeFlags ++ [
     "KERNELRELEASE=${kernel.modDirVersion}"
     "KSRC_BASE="
     "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
