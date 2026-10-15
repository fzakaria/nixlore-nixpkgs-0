From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bcachefs-tools: stop the kernel module from referencing kernel.dev
Date: Thu, 15 Oct 2026 09:47:25 +0000
Message-ID: <574375.patch.f3830f842bba@nixpkgs.nixlore.dev>
In-Reply-To: <574375@nixpkgs.nixlore.dev>
References: <574375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574375/commits/f3830f842bbaa1670226a4bee7b6e0d25009e3de
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When boot.supportedFilesystems.bcachefs is set, kernel.dev becomes a
runtime reference of the system. kernel.dev in turn references the LLVM
toolchain recorded in its build/include/config/auto.conf.cmd,
so ~2.9 GiB of clang, llvm and lld end up in the system closure.

Strip the modules before they are compressed, like zfs already does,
and pass --remap-path-prefix to rustc so the paths it bakes in
via file!() are remapped as well.

On linuxPackages_cachyos (7.2.10-cachyos, zstd-compressed modules) the module's
closure shrinks from 2910 MiB to 1 MiB and it goes from one reference to none,
with modinfo and the symbol table unchanged.
---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index 6edee5d4f8bb..bf55942ae8cf 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -29,8 +29,16 @@ stdenv.mkDerivation {
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     "INSTALL_MOD_PATH=${placeholder "out"}"
     "RUST_LIB_SRC=${rustPlatform.rustLibSrc}"
+    # remove references to kernel.dev, which was added by rustc
+    "KRUSTFLAGS=--remap-path-prefix=${kernel.dev}/="
   ];
 
+  # Modules are installed compressed, so the generic strip hooks skip them.
+  # Strip before compression, like ZFS kernel module does.
+  postBuild = ''
+    find . -name '*.ko' -print0 | xargs -0 -P$NIX_BUILD_CORES ${stdenv.cc.targetPrefix}strip --strip-debug
+  '';
+
   installPhase = ''
     runHook preInstall
     make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd) modules_install "''${makeFlags[@]}" "''${installFlags[@]}"
