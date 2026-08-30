From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.wireguard: remove
Date: Sun, 30 Aug 2026 06:11:02 +0000
Message-ID: <557917.patch.82bc7176ca33@nixpkgs.nixlore.dev>
In-Reply-To: <557917@nixpkgs.nixlore.dev>
References: <557917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557917/commits/82bc7176ca33cdeaf5c35c911d38306c9420727a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the last kernel that was older than 5.6 was removed a year ago
---
 pkgs/os-specific/linux/wireguard/default.nix | 62 --------------------
 pkgs/top-level/linux-kernels.nix             |  6 --
 2 files changed, 68 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/wireguard/default.nix

diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
deleted file mode 100644
index b5f161ef3948..000000000000
--- a/pkgs/os-specific/linux/wireguard/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  kernel,
-  perl,
-  wireguard-tools,
-  bc,
-}:
-
-# wireguard upstreamed since 5.6 https://lists.zx2c4.com/pipermail/wireguard/2019-December/004704.html
-assert lib.versionOlder kernel.version "5.6";
-
-stdenv.mkDerivation rec {
-  pname = "wireguard";
-  version = "1.0.20220627";
-
-  src = fetchzip {
-    url = "https://git.zx2c4.com/wireguard-linux-compat/snapshot/wireguard-linux-compat-${version}.tar.xz";
-    sha256 = "sha256-skbho3e49lZ/GLp/JDQpf/yXIEjes86aYtw/dn6e0Uo=";
-  };
-
-  hardeningDisable = [ "pic" ];
-
-  KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
-
-  nativeBuildInputs = [
-    perl
-    bc
-  ]
-  ++ kernel.moduleBuildDependencies;
-
-  preBuild = "cd src";
-  buildFlags = [ "module" ];
-  makeFlags = [
-    "ARCH=${stdenv.hostPlatform.linuxArch}"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-  ];
-
-  INSTALL_MOD_PATH = placeholder "out";
-  installFlags = [ "DEPMOD=true" ];
-  enableParallelBuilding = true;
-
-  passthru = {
-    # remove this when our kernel comes with native wireguard support
-    # and our tests no longer tests this package
-    inherit (wireguard-tools) tests;
-  };
-
-  meta = {
-    inherit (wireguard-tools.meta) homepage license maintainers;
-    description = "Kernel module for the WireGuard secure network tunnel";
-    longDescription = ''
-      Backport of WireGuard for kernels 3.10 to 5.5, as an out of tree module.
-      (as WireGuard was merged into the Linux kernel for 5.6)
-    '';
-    downloadPage = "https://git.zx2c4.com/wireguard-linux-compat/refs/";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index adeb82a2914a..533390450535 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -582,12 +582,6 @@ in
 
         vmware = callPackage ../os-specific/linux/vmware { };
 
-        wireguard =
-          if lib.versionOlder kernel.version "5.6" then
-            callPackage ../os-specific/linux/wireguard { }
-          else
-            null;
-
         x86_energy_perf_policy = callPackage ../os-specific/linux/x86_energy_perf_policy { };
 
         xone =
