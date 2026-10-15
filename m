From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux-kernel: remove kernel.dev references from all rust kernel modules
Date: Thu, 15 Oct 2026 09:47:26 +0000
Message-ID: <574375.patch.dcd9251e3076@nixpkgs.nixlore.dev>
In-Reply-To: <574375@nixpkgs.nixlore.dev>
References: <574375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574375/commits/dcd9251e3076ca142571879d1b6c361e3832593a
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 2 --
 pkgs/top-level/linux-kernels.nix                 | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index bf55942ae8cf..f38fa3e88da4 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation {
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     "INSTALL_MOD_PATH=${placeholder "out"}"
     "RUST_LIB_SRC=${rustPlatform.rustLibSrc}"
-    # remove references to kernel.dev, which was added by rustc
-    "KRUSTFLAGS=--remap-path-prefix=${kernel.dev}/="
   ];
 
   # Modules are installed compressed, so the generic strip hooks skip them.
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index ddf0b424ade9..a98d03c5bc34 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -240,6 +240,8 @@ in
           "KBUILD_OUTPUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
           "DEPMOD=true"
           "INSTALL_MOD_STRIP=1"
+          # Remove kernel.dev references added by rustc from out-of-tree modules
+          "KRUSTFLAGS=--remap-path-prefix=${kernel.dev}/=/kernel/"
         ];
         # Obsolete aliases (these packages do not depend on the kernel).
         inherit (pkgs) odp-dpdk pktgen; # added 2018-05
