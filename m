From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux: Override KBUILD_IMAGE in installFlags for riscv
Date: Sun, 29 Nov 2026 01:16:06 +0000
Message-ID: <594828.patch.fea324785ebb@nixpkgs.nixlore.dev>
In-Reply-To: <594828@nixpkgs.nixlore.dev>
References: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828/commits/fea324785ebb3cc41f051794fe644c7ce6f41530
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Linux 6.10, both "make install" and "make zinstall" always
installs the configured image type depending on configs
KERNEL_<compression> and EFI_ZBOOT. Force "make install" to install the
specified target by overriding KBUILD_IMAGE, so that specifying a target
here works.

KBUILD_IMAGE is mentioned as overridable in the root Makefile, so we
override that instead of boot-image-y. This would hopefully be slightly
less fragile.

This should not change behavior on < 6.10 since there "make install" is
implemented by overriding KBUILD_IMAGE in arch/riscv/Makefile.

See https://git.kernel.org/torvalds/c/e79dfcbfb902a99268cc8022031461da7a8e2bc8
---
 pkgs/os-specific/linux/kernel/build.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 03b32b17ba74..d6c27fa1d21b 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -294,6 +294,13 @@ lib.makeOverridable (
     ]
     ++ optionals buildDTBs [
       "INSTALL_DTBS_PATH=${placeholder "out"}/dtbs"
+    ]
+    ++ optionals stdenv.hostPlatform.isRiscV [
+      # arch/riscv/Makefile always installs $(KBUILD_IMAGE) since v6.10.
+      # The install and zinstall targets are the same.
+      # The KBUILD_IMAGE defined in arch/riscv/Makefile also only depends on config.
+      # Therefore, override KBUILD_IMAGE here so we install the right one based on target.
+      "KBUILD_IMAGE=arch/riscv/boot/${target}"
     ];
 
     depsBuildBuild = [ buildPackages.stdenv.cc ];
