From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/58] linuxPackages.corefreq: sign kernel module with kmodigest
Date: Fri, 23 Oct 2026 19:21:51 +0000
Message-ID: <578004.patch.8cc759262b41@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/8cc759262b41701923a2b20dafefcd2c87b87eaa
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install runs the kernel's `modules_install`, so only the signing
rule was missing. Also link the userspace daemon with the wrapped
compiler: the unwrapped CC from `kernelModuleMakeFlags` breaks the
link.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/corefreq/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/corefreq/default.nix b/pkgs/os-specific/linux/corefreq/default.nix
index d6e0ca01d286..a8f678eb7634 100644
--- a/pkgs/os-specific/linux/corefreq/default.nix
+++ b/pkgs/os-specific/linux/corefreq/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
   # See the official readme for a list of optional flags:
   # https://github.com/cyring/CoreFreq/blob/master/README.md
   extraFlags ? [ ],
@@ -26,6 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
     "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     "INSTALL_MOD_PATH=$(out)"
   ]
+  ++ kernelModuleMakeFlags
+  ++ [
+    # The userspace daemon must be linked with the wrapped compiler.
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ]
   ++ extraFlags;
 
   preInstall = ''
