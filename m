From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linuxPackages.digimend: Drop unneeded NIX_CFLAGS_COMPILE
Date: Thu, 29 Jan 2026 01:29:34 +0000
Message-ID: <484933.patch.7f8e850ba4c7@nixpkgs.nixlore.dev>
In-Reply-To: <484933@nixpkgs.nixlore.dev>
References: <484933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484933/commits/7f8e850ba4c7704a4fcb7203f2483c055f451cbe
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This use was added in ddf273588e069b5267d116d8539dab09e8bb55ba.

It *necessarily* has to be unneeded, as using kernelModuleMakeFlags and
the kernel's out-of-tree build tooling forces the unwrapped `cc` to be
used.

See here: https://github.com/NixOS/nixpkgs/blame/f86e9fe549f551d6bb738a1d01efa7d61b2da3e7/pkgs/os-specific/linux/kernel/common-flags.nix#L10-L11
---
 pkgs/os-specific/linux/digimend/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/digimend/default.nix b/pkgs/os-specific/linux/digimend/default.nix
index c5292d70cb1b..2229ac5ab0fc 100644
--- a/pkgs/os-specific/linux/digimend/default.nix
+++ b/pkgs/os-specific/linux/digimend/default.nix
@@ -22,9 +22,6 @@ stdenv.mkDerivation {
     sed 's/depmod /true /' -i Makefile
   '';
 
-  # Fix build on Linux kernel >= 5.18
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=implicit-fallthrough" ];
-
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
