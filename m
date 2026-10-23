From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/58] linuxPackages.linux-gpib: sign kernel module with kmodigest
Date: Fri, 23 Oct 2026 19:21:52 +0000
Message-ID: <578004.patch.b4dbd68be83e@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/b4dbd68be83e31a0acc38e46733bf945308d7979
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install already runs the kernel's `modules_install`, but without
a `cmd_sign` override the module was left unsigned and without the
per-module certificate that the kmod aggregator expects next to every
external module since PR #571181. Pass `kernelModuleMakeFlags`, which
routes the signing rule to the deterministic kmodigest.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/applications/science/electronics/linux-gpib/kernel.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/linux-gpib/kernel.nix b/pkgs/applications/science/electronics/linux-gpib/kernel.nix
index 9529f2ee1713..3c680edafbe2 100644
--- a/pkgs/applications/science/electronics/linux-gpib/kernel.nix
+++ b/pkgs/applications/science/electronics/linux-gpib/kernel.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   kernel,
+  kernelModuleMakeFlags,
   pahole,
 }:
 
@@ -22,7 +23,8 @@ stdenv.mkDerivation (
     makeFlags = [
       "LINUX_SRCDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
       "LINUX_SSRCDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
-    ];
+    ]
+    ++ kernelModuleMakeFlags;
 
     installFlags = [
       "INSTALL_MOD_PATH=$(out)"
