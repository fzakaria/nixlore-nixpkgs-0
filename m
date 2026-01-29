From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linuxPackages.nvidia_x11.open: Drop unneeded NIX_CFLAGS_COMPILE
Date: Thu, 29 Jan 2026 01:29:35 +0000
Message-ID: <484933.patch.857adb6674b6@nixpkgs.nixlore.dev>
In-Reply-To: <484933@nixpkgs.nixlore.dev>
References: <484933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484933/commits/857adb6674b6f18b6719976d2a700819fa3389d1
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usage of NIX_CFLAGS_COMPILE was added in 2023, in commit
2a6b15d371f31796c8bcd6521328b109a04608ef.

When going back to that commit, removing the added flag, and
building with:

 $ nix-build pkgsCross.aarch64-multiplatform.linuxPackages.nvidia_x11_beta_open

...the build fails.

With the current state of Nixpkgs, the build completes whether
or not the flag is used.

This *necessarily* has to be unneeded, as using kernelModuleMakeFlags and
the kernel's out-of-tree build tooling forces the unwrapped `cc` to be
used... *For `CC` uses*.

This situation may be a bit wonkier than the others, since `CXX` usage
is *not* affected by the (debatable?) regression. This can be observed
experimentally by setting `NIX_CFLAGS_COMPILE` to some bogus value that
won't work. The build will fail only when invoking the C++ compiler.

Context here: https://github.com/NixOS/nixpkgs/blame/f86e9fe549f551d6bb738a1d01efa7d61b2da3e7/pkgs/os-specific/linux/kernel/common-flags.nix#L10-L11
---
 pkgs/os-specific/linux/nvidia-x11/open.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
index e095cc47facb..fe4d1acb44e2 100644
--- a/pkgs/os-specific/linux/nvidia-x11/open.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/open.nix
@@ -58,7 +58,4 @@ stdenv.mkDerivation (
       inherit broken;
     };
   }
-  // lib.optionalAttrs stdenv.hostPlatform.isAarch64 {
-    env.NIX_CFLAGS_COMPILE = "-fno-stack-protector";
-  }
 )
