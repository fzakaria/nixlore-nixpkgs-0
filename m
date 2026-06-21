From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-x11: strip debug info from the kernel modules at install
Date: Sun, 21 Jun 2026 20:20:03 +0000
Message-ID: <534025.patch.0a7f341dc153@nixpkgs.nixlore.dev>
In-Reply-To: <534025@nixpkgs.nixlore.dev>
References: <534025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534025/commits/0a7f341dc15318e2bef66178bc0005477ffb4924
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modules record absolute `${kernel.dev}` paths in DWARF that the fixup
`strip` can't reach as it's already compressed, so `allowedReferences = [ ]`
only passes when compression hides the hash. When setting `MODULE_COMPRESS_ZSTD`,
the hash is not hidden, causing this module to fail to build.

This commit strips the module before compression.
---
 pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
index 9e6998017f87..1ba5815aa381 100644
--- a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation {
     ];
 
   buildTargets = [ "modules" ];
+  installFlags = [ "INSTALL_MOD_STRIP=1" ];
   installTargets = [ "modules_install" ];
   enableParallelBuilding = true;
 
